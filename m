Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406302;
	b=rW5tRuUBs3ChTicrZPca30YhsPzpVGAKKywqxcksbU+pR/lb86QdmDnvIr/MMhcAkuIV
	 ogkwVVAtDUyX1jj5hjeqE8K9xjO94FrgC5zYneuFfXlHH96kIfd/vsTNQYsfy50MirO8A
	 DpeDrUh+cwH31k8NC3NBZqfJ0tJ3dSftpu/Ta1Zx8K/Ls2V+1bRJWkm8nBxL7FQnfiBi3
	 RBu3H+HUnQLV17D915KS03CNo435S6tH708xoMbDSQoz8gelW1AsKpvCbXNPyZpIukMcc
	 lbM44ncCiXTOPpPI4izdUCSl+DmdHTQniiwtOKemI14kD2n7SiRMX27zYJqu0mVU8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EYRiipe7jdBn2EI7WDpWYFHyOLopF4I8UrvNDs48MHE=;
	b=JCnnAEmiqNefTlXt7ntGKIa684gM9HL7ZfkeE9Jyq7yI/5NBRGtlHPBYZF2KqZBKapGV
	 IHMW4N3TUe+mZ6DntlvUN+B3t5NNIoeFgqrwmHpK5O7Mj9DMOjzxeUBsr3NiMbK5m8Zqt
	 afEhOnJQMnVBpV5vqLEVw+MYemUfOa1FTfkQxjRxmPgsUCWMfiOhzAzlNrrnbSypi8dj/
	 MpuY3r6pzB26OqRX//K6OEwTfNExj05waMPCw7/iQBXN7bCucMgQ/QE3P8AMj2waPnfSt
	 aOK4ADpzezdC4yC5bfc62t9naA8DMOT76juaqIOR/eA7yQ2OZWNXiDAwDuczGroEDow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPQyuyLh;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A8C606A68C
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A8C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPQyuyLh
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso9384425ad.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406301; x=1798011101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EYRiipe7jdBn2EI7WDpWYFHyOLopF4I8UrvNDs48MHE=;
        b=YPQyuyLh7Uz+xLUwtqZa3F/hNrBB5WB3mUDdUJ+z1skqcrz/RHgN718Fe8j0WrTb37
         jK3VzuRPHqYSl9JSHJeGp9+EYaCZVps4KiITPGHfycZmxiGg6Z/nRguroufS9OG8T9pZ
         t02aDPBv8D4jMu3uOa/ZI3lle5D83a549thwKx+Au7GSqfS4EnHULyikqhNhF7MLc8Qk
         X3k8DueSuiqtE3e4hSQFrdZ3YaksqB/HuI1VpoUEAYh3cfMjStfukTDFTZXNTFbnDCec
         mc+PcRQX/K2yNVF1YFXSS0SKCR6Oo+Jom0GhDNjml/AgOHiab546MdjgoMcOSHPR2RLO
         Bvxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406301; x=1798011101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EYRiipe7jdBn2EI7WDpWYFHyOLopF4I8UrvNDs48MHE=;
        b=uV5/VoxxHYgcAxg47gJi4zo5dU/iZYcuOMx2voKYlqUqkIRGUw475OewgfnVaJ3wq2
         TVYwmQrWGQbR1PbMom+PNwDEOnmRzD4oeVlLRnz2Sk/M/ic918i6PKQJFyS4phhIESyP
         v5glMT0pcgfp2Z7/ri7v4L4RebHoM6JoIa2AUxN2lOcSZdL5MtjPKu1v9sO4hWMP2EOU
         DvKno+pXUxqOmhl1eHCQ8BJZP0E59yis4ENYrAnHzQ7NRrR+6iiEZ3s7NlWb1+EKVb5X
         Nz0v6TWV+kM+ar0HCl6nLc307KirK+l4liGQz1YdlPwD+00on7Qvdc97mxI5dNOi5Qx+
         +FOQ==
X-Forwarded-Encrypted: i=1; AL+hErEtGnEZhBzq/n8zrQigWTHh5f2it3AcTCq9IsSXq35EZsy98oV1CUI8COv/r6ixI2XCtnRzGjOWV14wDr3+MHd1VzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXJ8mECLgi7k3x6gfZo1gu2Fro0oqbh/gJDhpzaZA9e7PYJZlK
	M35VC9OKlblBAw+pieNU6ZHiLzFjcJbErJECXMEakSISiuYRYEMvtamN
X-Gm-Gg: AZFdTZfVz3W8KqS8psBKnxuiUKxcUCvDOViESd4qrQJJhD27TbCHTFOWJSqrOGJyGm9
	d/hrb9shIa6JaPgOdlbt6hZfcrU6okKh3+Yy82t7vm6eq+vLnN3hgbxNQL6Y+c9OCZsCupIPrPi
	IZadpYHcHLXKCxf3E6W5idA4jY8Os+ZWSPQasv8KKiUiX/Ade79JFgxSfTXZhSLn9dkOlTmjt+l
	A2kUc40mhtlf/LkZzE4SDvMPeEsEmijlgb2iatKQyXLjy+xfU7es9EgC/D5MAHOiU3Rt9Xnxsbt
	1AGuOJrW0OZwpiz1OrL3PRxmsI3SXdlZ+318IO4E4aw7we/1YkqKjvOgBu80UNqzvB85/eMO5AS
	qWHFxGa591oK1r9jTYzbkJ+Xy05Tv+IWYntoDZ49w+PNrAOcLNuCHEBw3ldbQBedntAkeAfFbzS
	iAXEwViNMActQORjQu9NcmlXSiXHuzwu0SpVZ73KRmzHa6btmSnQumVE7kWXLf3Ks73uxltaEKy
	a1I0bmZAAXh/KsmRV0enIXojXlG9iMk+PpTJ8oUe49/qjcXVqIq37mhs3WtDwRrHmdH046k64nK
	OuTTv5q9y0r67g0vXWs1QCPktsLYc1pA+U+tngg15rveQjvJanLZqUvoNgyFrBSz+o83B31s/Vo
	hA1w=
X-Received: by 2002:a17:903:1107:b0:2f5:319:a2f6 with SMTP id d9443c01a7336-2f51feeda5emr17146035ad.46.1797406300891;
        Tue, 15 Dec 2026 23:31:40 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5319ac029sm4344425ad.56.2026.12.15.23.31.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 23:31:40 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH] tracing/filter: avoid redundant strlen() in pointer string filters
Date: Wed, 16 Dec 2026 15:31:22 +0800
Message-ID: <20261216073122.72937-1-dragonliu2018@gmail.com>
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

Compile-tested with gcc 14.2.0 (x86_64 defconfig, W=1). Not runtime-tested,
as my build environment cannot boot the kernel.

Signed-off-by: Liu Zhenlong <dragonliu2018@gmail.com>
---
 kernel/trace/trace_events_filter.c | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 2b040131fd90..096b50056be0 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -803,10 +803,11 @@ struct ustring_buffer {
 
 static __percpu struct ustring_buffer *ustring_per_cpu;
 
-static __always_inline char *test_string(char *str)
+static __always_inline char *test_string(char *str, int *len)
 {
 	struct ustring_buffer *ubuf;
 	char *kstr;
+	long copied;
 
 	if (!ustring_per_cpu)
 		return NULL;
@@ -815,16 +816,19 @@ static __always_inline char *test_string(char *str)
 	kstr = ubuf->buffer;
 
 	/* For safety, do not trust the string pointer */
-	if (strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE) < 0)
+	copied = strncpy_from_kernel_nofault(kstr, str, USTRING_BUF_SIZE);
+	if (copied < 0)
 		return NULL;
+	*len = copied;
 	return kstr;
 }
 
-static __always_inline char *test_ustring(char *str)
+static __always_inline char *test_ustring(char *str, int *len)
 {
 	struct ustring_buffer *ubuf;
 	char __user *ustr;
 	char *kstr;
+	long copied;
 
 	if (!ustring_per_cpu)
 		return NULL;
@@ -834,8 +838,10 @@ static __always_inline char *test_ustring(char *str)
 
 	/* user space address? */
 	ustr = (char __user *)str;
-	if (strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE) < 0)
+	copied = strncpy_from_user_nofault(kstr, ustr, USTRING_BUF_SIZE);
+	if (copied < 0)
 		return NULL;
+	*len = copied;
 
 	return kstr;
 }
@@ -853,12 +859,11 @@ static int filter_pred_string(struct filter_pred *pred, void *event)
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
@@ -870,12 +875,13 @@ static int filter_pred_pchar(struct filter_pred *pred, void *event)
 {
 	char **addr = (char **)(event + pred->offset);
 	char *str;
+	int len;
 
-	str = test_string(*addr);
+	str = test_string(*addr, &len);
 	if (!str)
 		return 0;
 
-	return filter_pchar(pred, str);
+	return filter_pchar(pred, str, len);
 }
 
 /* Filter predicate for char * pointers in user space*/
@@ -883,12 +889,13 @@ static int filter_pred_pchar_user(struct filter_pred *pred, void *event)
 {
 	char **addr = (char **)(event + pred->offset);
 	char *str;
+	int len;
 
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

