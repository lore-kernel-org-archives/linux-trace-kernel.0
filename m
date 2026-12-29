Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549419;
	b=icnBum+wd1uxsQxTvEgupyeWwrHB1CfTNgopYiPxM6QkKL/eAe+aCtKOR2WJ6lJskcDP
	 w13aKKWNqt05bOh2f2TwaYamKxHudgSnTOJp/WdwRz2bxEbZvrjbdQyADEXr/f/0se/zH
	 xCfJu5Gay6KnGxE++/ZqLZU6RdaawM+AchORZDmO0My79CuGxs84aw1Uul3EGS1U8zwaL
	 IRowTDqNcdhO0Pko8N5OQdWdcVtncKxC7pbQFCUnQR2H8jAn9Gp+ZuGLo3AECxvUCXb8Z
	 qFY0oam4M6+7edscQdiR+eAzF4P3WfeL0psTyrC9wTiUbCz17A0Rr/n1QQhExbh8FDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549419;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QoYqZiF5b6p+DlMkYGcfwetJwCSMRmIsLAf7ipzIr3E=;
	b=VuZJjXACjL/PkXNr4ExjlhskyVxO3lR3WXVmYX7SAKJwxTYImPz44e1rcRxaTMtpg6T6
	 knUo6o3WoqtNuqjUJ5JBoMYqQn0Pu0PhrQnOStggHWdqqtrDX1hdVlNuC2Xo+yOl833QX
	 MLp356GUudwcEaa5d32JSka2wmDqPJgATUqlwOkLKOd4+jUEyddlKW9pVpS0LC65yJ11Q
	 qCBxgH8FCC5Pi7lBmXgrQrbpGgDyCc7w4YpswJjeMulB54swXcNsKOBlOx/rxOnhHW5a6
	 KueAf4PYygOva2/0n+wiZJcdc3OZbhOqAttLuF36S4yEOjrX0CBDnWhA7ClJukZfs/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juwncqqJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08F9606A330;
	Tue, 29 Dec 2026 13:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juwncqqJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549419;
	b=TtqcX/88o7AFRQZ3qP8cXRKha4zItC8z+F+9yx5ubdDjlaprMKfJsx2ufT1/9ekaglOx
	 VmocoTlCcUEz0D8fzCjetlcWzOerz11NkiQSMxIarz/kKBw2JdjKPmqUquUrQBMb/fdCN
	 esNwaFF8cUhVLcvXvd71QOmxAjpd3j8IyIeEIAAqSd3zull7c6THPg6ULesjjw3oVKijQ
	 OjTZNOc+lRx56c9vivHKsoysoynBkqZDnGJyVn3Wa42eTgsVgbYjR2jlsEaNPkxCMCdJ7
	 yMCtB3bdeR7tHcR7Z8FhKm/202nDP+yBGp8+5Ag6vmvpN2UQLL8xHm16o2DbtcnAeqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549419;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QoYqZiF5b6p+DlMkYGcfwetJwCSMRmIsLAf7ipzIr3E=;
	b=L2lxB0vZg7fLHGS7HVtGTOrGA8JEWnRm0JA189ykYMMwR0esSrYlqjacwTWh2EZvk9eQ
	 mfRMGo+qNrgI7FDq+RGU0fHObczX0DYi2efjDSS563asZFlqP3754gGBol59Dq/kfenRF
	 cSDmi0udYNIErfHxECWDQ/l0sQrN2vchx3Aposv00QCJ3QGTR8rSGMGfHyIqaCKnN8+xS
	 LaSaGKvjBZN5x0BYopBKSV/WcbPg0Su7WTGmANa6yeGh9/PAThmAD0QJvMmF6Nqu0qQBq
	 NNYHnqGemqQ62Tkoha1S9+GFoRoMBhKenFmhfhukY8xahDz8509IAavyIxlz+HNU7dw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 12A911F000E7;
	Tue, 29 Dec 2026 13:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549419;
	bh=QoYqZiF5b6p+DlMkYGcfwetJwCSMRmIsLAf7ipzIr3E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=juwncqqJeto3pBak5zRWY/XUo+713gYgYMtkEz6PglO4IfYlQapGw/GrTo1agZ9JF
	 xNgaBmayK7wQ3er1rM1LadNsnsSMFTHjxwX5V6uFbrQKPFEdzEBbo/RwvCrUJHCG3I
	 LPDFa+trF05dftS0FryYB7uxsd2Jgzz9JrtKFOixoMyHcO+suT8IZDgbCHFXlhc46k
	 SVw1fWpvDWtgPRR5I1ZZLJBLaYv9wMKRwBMS3knNUmCdPLHy6LDRQFVbeizvZdFP0l
	 vCDL/w2duTrVVKbOnJJV5zYxlQKx6JORCcfXjsJ2dx+2j/bg6Z2rQMMu0apbS0jvJc
	 gliXGDjwURMlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 635B858690;
	Tue, 29 Dec 2026 13:03:38 +0000 (UTC)
From: pikammmmm via B4 Relay <devnull+email.pikammmmm.xyz@kernel.org>
Date: Tue, 29 Dec 2026 14:03:38 +0100
Subject: [PATCH] rtla: Fix hang on broken CPU lists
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
Message-Id: <20261229-rtla-cpu-list-v1-1-a2e02fefbb5c@pikammmmm.xyz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAxFf2Xk2cBSdDB/RXxou+gis46kG8LYv
 6/Vx3O552xgrMIG12YD5VVMPqkAnRqIo09PRhkKg2tdR871qHnyGOcFJ7GMXUuBLi7QuScozqz
 8kO+vd7v/2Zbw4phrpD6CN8agPsWxTm9vmRX2/QAJUNI7igAAAA==
X-Change-ID: 20261229-rtla-cpu-list-601b152b1491
To: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>
Cc: linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 pikammmmm <email@pikammmmm.xyz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549417; l=2426;
 i=email@pikammmmm.xyz; s=20261228; h=from:subject:message-id;
 bh=+PTh4D0PhJxg27TIRmrRt+LoEPKa6b9C4fNPPqr4HK0=;
 b=3XnG+ZUnqQbqL13zHtJHVzEYZKCiyI9oA0qA0XdVHthRu4PgW2QlZmxO6RGRZh0v0u/bDUaqs
 a2KdVg+8+eEC1h7yb9D6KE7reztItrTd07PajWyvGbr7XbtBsQ8qRs3
X-Developer-Key: i=email@pikammmmm.xyz; a=ed25519;
 pk=/P1UF5GXqUrPdFRlXEmlqr0QqSnViie0TzrSESC3Erk=
X-Endpoint-Received: by B4 Relay for email@pikammmmm.xyz/20261228 with
 auth_id=2029
X-Original-From: pikammmmm <email@pikammmmm.xyz>
Reply-To: email@pikammmmm.xyz
Content-Transfer-Encoding: 7bit

From: pikammmmm <email@pikammmmm.xyz>

rtla can hang when a CPU list has a space before a number:

  # rtla osnoise top -c "0, 1"

cpu_list_iterate() reads the 0 and saves it and gets to the space. atoi()
skips the space because it is unimportant to it and reads the 1. But the
loop after it only moves past digits so the position never changes and
the same CPU is read again and again.

The same happens with a space in a range like "0- 3" and with the -H
option.

Check for a digit before reading a number and reject the list if there
is none.

Found with Claude Code which also wrote the first version of the fix and
the unit test lines. Tested with and without the patch using the command
above and the unit test.

Fixes: b1696371d865 ("rtla: Helper functions for rtla")
Signed-off-by: pikammmmm <email@pikammmmm.xyz>
---
 tools/tracing/rtla/src/utils.c        | 4 ++++
 tools/tracing/rtla/tests/unit/utils.c | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/tools/tracing/rtla/src/utils.c b/tools/tracing/rtla/src/utils.c
index 5d91c9151..f8b8bacef 100644
--- a/tools/tracing/rtla/src/utils.c
+++ b/tools/tracing/rtla/src/utils.c
@@ -121,6 +121,8 @@ int cpu_list_iterate(const char *cpu_list, int (*callback)(int, void *), void *d
 	int i, cpu, end_cpu, count = 0, retval;
 
 	for (p = cpu_list; *p && *p != '\n'; ) {
+		if (!isdigit(*p))
+			return -1;
 		cpu = atoi(p);
 		if (cpu < 0 || (!cpu && *p != '0'))
 			return -1;
@@ -129,6 +131,8 @@ int cpu_list_iterate(const char *cpu_list, int (*callback)(int, void *), void *d
 			p++;
 		if (*p == '-') {
 			p++;
+			if (!isdigit(*p))
+				return -1;
 			end_cpu = atoi(p);
 			if (end_cpu < cpu || (!end_cpu && *p != '0'))
 				return -1;
diff --git a/tools/tracing/rtla/tests/unit/utils.c b/tools/tracing/rtla/tests/unit/utils.c
index cdd84ff89..f3d9fe4ce 100644
--- a/tools/tracing/rtla/tests/unit/utils.c
+++ b/tools/tracing/rtla/tests/unit/utils.c
@@ -133,6 +133,8 @@ START_TEST(test_parse_cpu_set)
 	ck_assert_int_eq(parse_cpu_set("-1", &set), 1);
 	ck_assert_int_eq(parse_cpu_set("abc", &set), 1);
 	ck_assert_int_eq(parse_cpu_set("9999", &set), 1);
+	ck_assert_int_eq(parse_cpu_set("0, 1", &set), 1);
+	ck_assert_int_eq(parse_cpu_set("0- 3", &set), 1);
 }
 END_TEST
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261229-rtla-cpu-list-601b152b1491

Best regards,
--  
pikammmmm <email@pikammmmm.xyz>


