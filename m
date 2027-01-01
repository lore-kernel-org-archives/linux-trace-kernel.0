Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805875;
	b=NFbVZkoVNJWjVHal3+0GdGFenKbL+29CNTFElfDR/pu/Z1wdHG3GXu5+PaTVo66wpkJN
	 LIZsl6eO/tb/viAhtJwZ7NK2Ba7kSaCbkPLqXZqIhBxcIF2fqmiAb1P+DcThlVjw/bzk6
	 JDWY3B1o9gsbGQU9PaC9g09dfKhDlAmzHDeJyR991+/h2rMflhsR9HarL1xLMOKK985Oh
	 zWdIpXKt4bYnbyTc6nLPkx7D7qmaIjgvVUQBfkDouYf4CxzfcSrCCDlwxKkp+Yvb9G8DU
	 YpV9qwwRAjllY6LkhcW8os0b7A2OlFteUiM9SaMkp7Bv0+LXTfqsHI1VXWa6GMDgQYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1sTq0rZNvFKOHDRCMSYKNaONrm9D4JYJbnsayPWKtKU=;
	b=mDR1qqOQuhLwWZRgXwp8T3sV+5AEtFTZuFOAR+w5l1gmZC55AbQ5/Q9rjvbrYwZXOyi4
	 hbywm6GbWQDyUd931AH0JaFEyfDKKJXPQOp2ame7Vgcw2TUJCCdJaU1NbtMv7w20R0JyN
	 FRPfeGn2UZ9vtDW4+rWSns95PUSwySRF/IVtLZMd2UhfCZDj6E/KTf1MZO/NXChoBGoTZ
	 6ooPIERQx5AicD2KPWVEx9HK7Pwh3wYNb+p27+2FdqwzFvkZKPp7CgLzBMrWNvVHyqvu1
	 ny1tyoUlbxRTVHHg9J04ffgEXcorEXVK/KwdOzF2gJX7ap7WjVpU00WbmwOJrJ2JtNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNxWwu1P;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B02606A31F
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNxWwu1P
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so3624360a12.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 01 Jan 2027 04:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798805874; x=1799410674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sTq0rZNvFKOHDRCMSYKNaONrm9D4JYJbnsayPWKtKU=;
        b=TNxWwu1PSfTd1m1YMs3W7EiSi636LJKbycnI297O8WgerVynW6b6jpIwvuz6ji5XgY
         eAa1ipmo3Wt+v6BINnW7IfO7jX4ELCn7jhmh4znpxstNthcP0z9uHnLB8DVB5ezlACGu
         b6blyoDzveCo7LMrNsCChIw61r9KIs4GEY79O2exjWpKDkdw7Kdfu+JI+BRK+cGfAyVe
         ZYCYEUEVs4sn+ITtw+3XWGS2eUZ64rCVl/1Ba2BYtrfNomlBe2osr34RaBqI/+KyOmKE
         PvjZYGM9qKYfEjis9sQzFyQJrRIo057LMAaDS9pYKZldU1V3+VJQ4xsL2C4VFYRnmfd9
         9xqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798805874; x=1799410674;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1sTq0rZNvFKOHDRCMSYKNaONrm9D4JYJbnsayPWKtKU=;
        b=oxSyZSVJFhU6p6+99AzDuCXZ0iOHLRCzkqu4RbgGFTRjiaQqa2CXLz/nDbWtFJxE0J
         nL5ZOodQ6MtmlphzwevY6yLjU0zucXwp7QTsESygw5Vo+e9t0xSNzf0KX+fc5UiZ/C0c
         un6DmoMBO+VRUKOs132DO6tIHybxpKgERxr8/JboQscASmQgaan3ckkMOCT9HN9OHBXw
         110qiiwydT5xPGUc5nQKqVsDe+72LFy1qFacFjcAFQB2sDKugcg/nK0DXRXKOiIv+yG8
         5A1sFvbNlRJNLgdPY7PPtDFjT4ccm5F63DpMWmTHRnRJazHFyCPUI0k77lHIChwOIJO4
         crYQ==
X-Forwarded-Encrypted: i=1; AL+hErHoF3j3kFAxZOjwXSx6Q/ZZxyZuXvGdHastndrM4axFWLnW0COpfQKFG4vIEhUGRY2yLjZPGvX/hn0uEOXK4gQqKqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfC3Mkjh4JE4Tob2b8aj2XhKIpUhbRJXKK98/Rx9ouQ/Ugq7Wn
	NsjtbUkYifku2Cwe+dSd0tbNVDpylZI3zlQXMTDFRuWxBzz3M+CxPi+T
X-Gm-Gg: AZFdTZdfijkkcxozqs9Snuxd03jtY6Md6wwxn+9LF4l6qO+tcA9Ba3o7HXDTRcytvQz
	qIJH8XNg33MSbyuhzkGEmGJJLiP6eMTEtyJVMsXj+/bMU5GrCsDBzZjIJ3qi1xfQ3cdcbGPQ2Nv
	BIUkFg2WhxlzbYRzQyk/3Zw024nbh8e34PjXORF9PlbziRFgRHCf6XAaTjnYZ8TVCXbn2h3KyqV
	8IIsj+7Lonk0x56Iea4xrar1ENBPCyBKggzF+dJd7po53AwMudQHFViwTE4ms0CeYZezif63aZ5
	BslfmriGcKXw8yP+2dzSCY0fKljFFGRdMNMXyOIwJYbrQADWmVzI5Z6YnnDAcGFS4rxsTD8Sxj8
	obxbNa4RIP1EvYgi78CVl8VtD/CjxMRI4Ecp8NUdeM2Qdx/a0uT59fK8SpdTlzpaYegq3xhYlB4
	PlDYvX/yKubzHYT9aH4cqFwiokjpcIhBK8vRB5bDGlKsVx+4U8dynCPjQOgclxZ10kiIb3M5bSs
	yXO2IH3AIL2RTpyjw7iNBms0Wxn2B8XcDImUW19BFkJ84Z5okJ/0Xe7EHXx1VKFYhySFT3D0SJI
	CpnDqjsbEpvPRuDcrP4rYn9h50hScmOzONS0hhxBAKCnWFZb+mp/
X-Received: by 2002:a17:90b:1c09:b0:3b9:744d:1f5a with SMTP id 98e67ed59e1d1-3bbbb8dde74mr23956188a91.50.1798805873904;
        Fri, 01 Jan 2027 04:17:53 -0800 (PST)
Received: from [172.25.0.2] ([112.10.199.210])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm31893113a91.4.2027.01.01.04.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:17:53 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/boot: Leave tracing unchanged on invalid tracing_on input
Date: Fri, 01 Jan 2027 12:17:52 +0000
Message-ID: <179880587203.954938.9208053365269342550@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

A malformed tracing_on value can turn off boot-time tracing. For
example, the following bootconfig enables the event but records no
initcalls:

  ftrace.tracing_on = 1x
  ftrace.event.initcall.initcall_start.enable

kstrtoul() leaves its output untouched on error. After reporting the
error, trace_boot_set_instance_options() still tests the initial value
of zero and calls tracer_tracing_off().

Only change the tracing state if the conversion succeeds. This also
makes the initializer unnecessary, as the buffer_size option assigns
its own value before using it.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 8490db06f914 ("tracing/boot: Add per-instance tracing_on option support")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 QEMU with lockdep. With initcall_start enabled, the
example above recorded 226 events instead of none. Separate instances
with a non-numeric value and an overflowing value behaved like the
control instance after the fix. All three diagnostics were preserved.
Also checked 0, 1 and 2 and ran the 06-instance boot-time selftest.

 kernel/trace/trace_boot.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..a1a97c2b35 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -28,7 +28,7 @@ trace_boot_set_instance_options(struct trace_array *tr, struct xbc_node *node)
 	struct xbc_node *anode;
 	const char *p;
 	char buf[MAX_BUF_LEN];
-	unsigned long v = 0;
+	unsigned long v;
 
 	/* Common ftrace options */
 	xbc_node_for_each_array_value(node, "options", anode, p) {
@@ -45,7 +45,7 @@ trace_boot_set_instance_options(struct trace_array *tr, struct xbc_node *node)
 	if (p && *p != '\0') {
 		if (kstrtoul(p, 10, &v))
 			pr_err("Failed to set tracing on: %s\n", p);
-		if (v)
+		else if (v)
 			tracer_tracing_on(tr);
 		else
 			tracer_tracing_off(tr);
