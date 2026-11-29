Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958965;
	b=FbFiCUbMOO0vZEG4nsZHgxz9IHOBMde0clNVCfZY2FsWC3+Unj5MKTT/WVg/e1nZ7cnn
	 mYZyyd+q9dpRdxIUWsBlFnAcY6a/0GAQ5njELYZ/gjiYnzjJc0aNAnOM4CoYA4LlBDvax
	 MpG/6jH08l9pMKKKK32gHALE8oyzbdoROqrumcIwosx4r5tmQTanIY/6wDUJzw10lO5e7
	 PyZadwDyC9U9UQDTdEcrI4uS1OSSxsQi1B+WIS1e3QaTTh960ddweCxITe1esiMa+luVj
	 z6ixcTEKVZAFPdH6xlX9pHbA23Izl8A7weVStGDF7fAJRv7o94c3yrSBpLY00l10afQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kmpXYGNA9xHdgfujTbBrKbDEB9DGzsyQX+uscw0O5zE=;
	b=E4O5dQ7QrXvj5CXGCkhBXEa9dj9eemORhe49KBy73i1GhsjoKs+kXvRtwpOTZ8LFYpXZ
	 ebhOVGUdpWPOyB/Qyj3xJjA7eSqfBTRwoid7xPrZqDZvkg2c/2zTeRhH9P56u8BpqOz+V
	 i8krT3/eu6bMOAzVtQ5r8Liz/6MJaCvzQxaD5jtKGhv1J2zZaJrFe4XnzW/t+ygDRh8bd
	 sE2clMwHnyYRZm78kNG0f6HTi5Y0KIIav1zkK9+Eel4APRzyd48nDOYUpzcIV1VIo0L2M
	 Ad/7sTfcwGkOGHAcxpHPJz6K7OXn9iTl1iRtsJEtZroMt2cRJNzqjjRGDDhFKuAD8gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTv2Fa1T;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC7C606A323
	for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC7C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTv2Fa1T
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so6788838b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958965; x=1796563765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kmpXYGNA9xHdgfujTbBrKbDEB9DGzsyQX+uscw0O5zE=;
        b=TTv2Fa1TCdwnIiDZ5xtE/krTSZ3AozSFcAMlMLm3KaX+jOUH2LVbozRTOAfmEi5334
         +fMoYC04TXt21fcwbKdQKQxH8hPZWewGjhYsmRt0vApTW3h4NvfDjshBK4ubGSAfTTUd
         fQEKS0UYKNI8L/xaNO4XF7v4lUvE63zbhLwqUtAilBfxf+3W0P3kL78gB8RPm/1+lgp8
         p9zsfIiETLjpqbhUdXw/iSCzu/dywnhTtyZOlYKTibzOiZhlloX4Iyp/+IKnJ6//eG40
         6ueMe501IgOVmA7uNn+Z8baM+6L2CDFnS6HG1lk/Gysvm74Vla5liPlNpUTQXdDiT+Rb
         TyNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958965; x=1796563765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kmpXYGNA9xHdgfujTbBrKbDEB9DGzsyQX+uscw0O5zE=;
        b=ItKzLfUxIA6RY2eJMFxRlTRt2gffm8Y9mZsiJrBzVhc/q3dNLs8SrgIuFgDHbW08kD
         RqEcdZ5AVGn/XrlHNgub4zdBJBauaCpwpwCmYocJQzW++pQxcTHU6W6M/pi3rNbvY6no
         AjJ/G8Km0oIzbrWR2kuYZiYdIKt1SRUlOVSSlHm+ejw9dMHya4fTR7ETT3vNFLCkoQoD
         8YPXgyBAu7Sk3o0ZcrtRZjvRkBM/H9llcThJmmEBdWK9SvgiftdNj3W3r/ET/0i3ovu4
         LrNq22D6J++6GSK5CRYzv10kgmssP8Amb9Lyy2p6zSwmPRn3RkoZg9pZoFlRskRcj+dh
         aeqw==
X-Forwarded-Encrypted: i=1; AL+hErHPaNylpVEKC/m91XPIW18PbTJ/BqNifXbgz3icNI2Yx3qF9/6NMDUdqMIujrq8icKU8MNVBTpe3IVdyWKaQmkb3LU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zbgm9t0LiIp7OXRPC3f4cQ9iChCBjVmWacdCi2EcTN8/q8vhG
	jXMyN0UnqLieaP1ZKWyJwJdHQLtq24AOyD9HRGSKh552OBxoyetyV/+LDaS9ZqRd
X-Gm-Gg: AZFdTZesMY01bTTc4JggXxwsYOocSo/OOrJ17sey8sju+70FCgZxor7tAbu4DfkpHtK
	CQCZLGoh9qe0LrvBZO5L1fGpQdlLtHc+tu6tUGlIBMi4GkbQZ3VR0wR9lbyxykp3G2yi23b8Q2e
	t/jh0oOiog4IhmCRQ15smB7X8O3v/Dg4tFG6YcgXGJ9sHpaPdXlqZwEJlwOKDaMz6iCHBRfn3Co
	IYY0/bl4/wX/ZjnoVyYr23O8FEpIVs2Lun+BkXwnKk7SEiKzkxJTPuGlKv/omEuO/pmMAqhITzK
	YCacpnPovhVfEWmTxwnLXD6zqJTApzEj8ZOstva1/jza8Cs5tZ5IKLFInI6+VRJjss5Of0ixnVB
	6+6cS48JhCjiptJtVDgYyIBOuArELuoGrfzXbvB/qfhKbR83Fvoks7uhlP8m9NNgOuCH7e24S3l
	nYlhLJBYUmMw6C/YreI2Bt9SoDe00ZH5K9X9dsHulZsu7SEbe74RIcf2mbuToCyER9Qam74YyPR
	W8p5E+OswplUnAvZ70I2vaf4yy6WpzV/IMZQ4DT9Fm/aLgJraShOwX+Vquy/fr8AL+ntNfQ6NOA
	0jmQKeeS6hnCa9XqDIAOV5bpB5UnQVKcpPxQr/jVjtAQDEWakiskN/OS10JsEDAtJIz1Bljrg9X
	7YfgvBFa8JK1Tul2oWz9V
X-Received: by 2002:a05:6a00:1d93:b0:899:915:792b with SMTP id d2e1a72fcca58-8c87d70b7bamr29375667b3a.54.1795958964633;
        Sun, 29 Nov 2026 05:29:24 -0800 (PST)
Received: from localhost ([182.216.53.174])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm15647404b3a.57.2026.11.29.05.29.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:29:24 -0800 (PST)
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Check for overflow in buffer_subbuf_size_kb
Date: Sun, 29 Nov 2026 22:28:56 +0900
Message-ID: <20261129132918.852689-1-jaewon8868@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The KB-to-bytes conversion in buffer_subbuf_size_write() can overflow and
wrap a huge request to a small value, which then passes the page-order
limit and sets an unintended sub-buffer size.  Check for it before the
multiplication.

Fixes: 2f84b39f4847 ("tracing: Update subbuffer with kilobytes not page order")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
---
 kernel/trace/trace.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 65b9d67647e5..45cffadd52f6 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -8337,6 +8337,9 @@ buffer_subbuf_size_write(struct file *filp, const char __user *ubuf,
 	if (ret)
 		return ret;
 
+	/* Reject values that would overflow when converted to bytes. */
+	if (val > ULONG_MAX / 1024)
+		return -EINVAL;
 	val *= 1024; /* value passed in is in KB */
 
 	pages = DIV_ROUND_UP(val, PAGE_SIZE);
-- 
2.43.0

