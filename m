Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494473;
	b=L/sxOVYhwk/UXQXhTaOX2AF5uSzDJF8jG+qFFv9NSg+N2LfEVuVp2KHBOcUSUEv4Pkfv
	 PgteC9mwIugNbhYoZkjnsXm8yvTfcPpSEb4saDwXSIyF+Q8AH4F1oW0trIpQyEh9QCXCF
	 meU5q3QZbwFM6G5770iFZlMqezcARAPRjqAZwitf2CpaqQ1evT6axjMiddtjobj/o+uVu
	 d3lc4Ua2hGqHQxvqIr+XN9YNZEmBEgOj8SZT/RjUvygrbl2L+MZ8kKPjIQ0xzmPWoMo+0
	 ZFuPpybt9t2NZEPtjlGpVFFL7k0kx/jkl6O9lb2aYXmzx9rllVqZ6/TOBmOIM33ftYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m6s/TCpirzI65PN0TPFdQqX9Tk4rhQbOf091jd2KIUM=;
	b=v6lREGoDCdsH5ZZkA3tUPAhvp3stqRATKHw6hReWdyiGxvBJ8cSPixkRFcBO0f+1A2bg
	 RTpm/EfUx4XAVTqKqZ+uUluWVbsHOk9grWtOlWRq+J92DSMnLtixTzsaK6l3opSbY1tq6
	 BO7fJt92Nt1C23sT3uYthsC/BYd7VQz9cY02mbF/nJRoxjZ9FcbPLRd/128hBoi2bV7L8
	 CLWBvmpo/QK3oBtrrNJcs+UgeuBC1hAOxGCsiCEkWNAOS/f8Y8AUslV8snWmAIKeKQZm4
	 M04314cBOWJMFTgsmtoL9O8pIA4QSJCfJdhCffhvfj5qJm8H2/RRUDSSLE4sEg1wN2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRs5VR1+;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E4C606A32D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E4C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRs5VR1+
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so197013b3a.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494472; x=1798099272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6s/TCpirzI65PN0TPFdQqX9Tk4rhQbOf091jd2KIUM=;
        b=zRs5VR1+9GYlCYfzJAsb9zfY9efZKnqhB+hoUpX4GXh+4bPeTijlW7bYQB3r/3gwpB
         Ex76enbUidOlilWQNTUtBKRE4Tek5WQKdcKLtpLPsqc7jTaDLPllPhNC1gvyhx+QNJE+
         OsCpKa3l9STgr8zU9Hv8ynRgX7fofwEVa1Avgh33PUiyBQJNn0qurDE5idmuojWI1Bp3
         yw1GUPjkapVm7w9SnIJlYb2hMByRvlor4ogTl1zE/8DFpTJCuEPxDj1zjXLZMWDHc0Qj
         dReYt1zPciRzB2hYhh9UuMZ4f7GgVoGKHACEoFtpWzZr6oFbq5SZ1gv1oydX8p5Yz2d7
         xIKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494472; x=1798099272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6s/TCpirzI65PN0TPFdQqX9Tk4rhQbOf091jd2KIUM=;
        b=jKRtzWvNYhI4zUvymaTJk/j4KlMSxypX+Q4nGnqAEEGWruk1xCICLIEKvA2fM+WN6G
         TfXyj4I4iOc0NCXo3YzpT8YsMQTl1aPtE0GW8JUydyWvYj5HhBxBEYQpfcqWZrbVHrHy
         up1ijDxQRuojk+r88CqdCjk3XW6LY5dl+AyoJsRYFP7Mk5pezDQ+/leu60peJ1Yz5i7Z
         k22B9tdiB0Fe6NWeLAdfy8I7QJoZNg5zaK/UI0IkYyAFm3qFBGTwJvCD115DyvEIfrQL
         za7q6sbAH18pf3keYn6RfPJUFlTJqIBgTeu4/Jz2alA2exaVixc5TO13R/3cXVaCAYfz
         xNTA==
X-Forwarded-Encrypted: i=1; AL+hErHGgsj/tamslrpI6cbHMplbhveL1GCSwJK0ZLzRpoUdK4e+qr34kwuMH0S9+LdRB/ZPO5JtDlw/eost5zHO+1fhVQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5AcmMTc1o6vmau17O0daJPoJ6Fzvai+qZ/E4N0AQ5QpgSKvXx
	EHWUgv0YWDuXMMFZSWe0iBO3dvMYT0k8jUts/tB34eqf6yzvbnPnujKa
X-Gm-Gg: AZFdTZe/gJamNMK+LTCsUk0oYiopcytgTY2kLrg5Y7eqUnl2U9YBf6EfDf3xW/a3Bnj
	BMygpusGBpIXqI33f/eRPAGZZf5ioWx0eUlZ8XMzm6M3OSsFvKJv7eI6eHVZyml3oMQGywKJR82
	aUWZaHrgvvnn7LwGAvj2wceYP51IuDJvSoQ6Otbni+iOC2L/Cx5bQgdRHsEZRy0cAseilRgN0Gw
	dAM6QEwV719t0vgbk3B5yfrXMLF54LxtObS/BWMB7PMSaa3ac2zOEOSmOXJBmEuTpjs43pyHdaR
	enjbATQbNc9YSbT1ET/Jzq2M8UezJc+kJ3gWwwivXWlw9XNgFfry81UbTfdf6sxydovTMfms60h
	EPeE1pngCFtbwDKqUHgtM0C+P/KacOin9V7Y+gSyObCbUvoSoEFXdwp7QSXrDscrLPzm9AYwUb7
	6ELoRP5Lexqo6KDcxmyySqlg7RqcW977Pfgq/AzYewtA2UGT5jEXZsioOb6AkQ+n1iqNzWBybrA
	B9cXuQhV6x8C/zNohngUd+rsnMEV3UxSrqOM3e95cXMrMV2CFyicYicnQGAL5JP5E7io5Kw5+sX
	AFFoGAMXrGHTcqyouZyLaHCgP7YQYKob3oAS+hsHVGtYgqLBIKUhgrYfHBxY90ABRCQr/JGs8r+
	TptY=
X-Received: by 2002:a17:90a:e7cd:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3b97019ede9mr760597a91.37.1797494471858;
        Thu, 17 Dec 2026 00:01:11 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm17678457a91.9.2026.12.17.00.01.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 00:01:11 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH v2] tracing/filter: Avoid redundant strlen() in pointer string filters
Date: Thu, 17 Dec 2026 16:00:54 +0800
Message-ID: <20261217080054.7239-1-dragonliu2018@gmail.com>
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

Pointer string filters (char * fields and .ustring) copy the string into
a per-CPU buffer with strncpy_from_kernel_nofault() or
strncpy_from_user_nofault(), and then call strlen() on the copy to get
the length for the regex matcher.

Both helpers already return the number of bytes copied, including the
trailing NUL, so it is exactly the length filter_pchar() needs.
Propagate that value to the matcher and drop the strlen(). This saves one
linear scan of up to USTRING_BUF_SIZE bytes per predicate evaluation.

Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
---
Compile-tested with gcc 14.2.0 (x86_64 defconfig, W=1). Not runtime-tested,
as my build environment cannot boot the kernel.

Changes in v2:
- Capitalize the summary phrase, as tracing subjects start with a capital
- Move the testing note below the "---"
- Drop the "copied" variable and assign the copy length directly to *len,
  which is now long

v1: https://lore.kernel.org/all/20261216073122.72937-1-dragonliu2018@gmail.com/

 kernel/trace/trace_events_filter.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 2b040131fd90..19758946c0a0 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -803,7 +803,7 @@ struct ustring_buffer {
 
 static __percpu struct ustring_buffer *ustring_per_cpu;
 
-static __always_inline char *test_string(char *str)
+static __always_inline char *test_string(char *str, long *len)
 {
 	struct ustring_buffer *ubuf;
 	char *kstr;
@@ -815,12 +815,13 @@ static __always_inline char *test_string(char *str)
 	kstr = ubuf->buffer;
 
 	/* For safety, do not trust the string pointer */
-	if (strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE) < 0)
+	*len = strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE);
+	if (*len < 0)
 		return NULL;
 	return kstr;
 }
 
-static __always_inline char *test_ustring(char *str)
+static __always_inline char *test_ustring(char *str, long *len)
 {
 	struct ustring_buffer *ubuf;
 	char __user *ustr;
@@ -834,7 +835,8 @@ static __always_inline char *test_ustring(char *str)
 
 	/* user space address? */
 	ustr = (char __user *)str;
-	if (strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE) < 0)
+	*len = strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE);
+	if (*len < 0)
 		return NULL;
 
 	return kstr;
@@ -853,12 +855,11 @@ static int filter_pred_string(struct filter_pred *pred, void *event)
 	return match;
 }
 
-static __always_inline int filter_pchar(struct filter_pred *pred, char *str)
+static __always_inline int filter_pchar(struct filter_pred *pred, char *str,
+					int len)
 {
 	int cmp, match;
-	int len;
 
-	len = strlen(str) + 1;	/* including tailing '\0' */
 	cmp = pred->regex->match(str, pred->regex, len);
 
 	match = cmp ^ pred->not;
@@ -870,12 +871,13 @@ static int filter_pred_pchar(struct filter_pred *pred, void *event)
 {
 	char **addr = (char **)(event + pred->offset);
 	char *str;
+	long len;
 
-	str = test_string(*addr);
+	str = test_string(*addr, &len);
 	if (!str)
 		return 0;
 
-	return filter_pchar(pred, str);
+	return filter_pchar(pred, str, len);
 }
 
 /* Filter predicate for char * pointers in user space*/
@@ -883,12 +885,13 @@ static int filter_pred_pchar_user(struct filter_pred *pred, void *event)
 {
 	char **addr = (char **)(event + pred->offset);
 	char *str;
+	long len;
 
-	str = test_ustring(*addr);
+	str = test_ustring(*addr, &len);
 	if (!str)
 		return 0;
 
-	return filter_pchar(pred, str);
+	return filter_pchar(pred, str, len);
 }
 
 static __always_inline int filter_dyn_string(struct filter_pred *pred,

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
-- 
2.55.0

