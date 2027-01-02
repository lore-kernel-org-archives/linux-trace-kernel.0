Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886771;
	b=fNWlH/QTMXQ/PEF0wxmvHelipXLE3NX7Y0bK+AW6LNfoo3VNpfdqlchQVKUznPhrXL1i
	 aJ+3KEW9oRJbiNU521Ux+j/6NJwAlNTrV3ZJtewscnSJJKK45SUEHzlrtW2/FiA6QTPdf
	 I7MTEqSkzGvYziby/41Bn5S5YTLFpONoUffErq3KkcfQImG9JnBntYGThzIT6Z9SQf6Vw
	 b7aX7KifFauwdsNgSPiBGULftH255kgca1YnXXue2MWGIU4rpL5bKXJHpXEOI4CRm2/xF
	 GfB4djhKz9jbGgww4+Jx/an8ofo5iDUA38BEDgMl6fIjpEPaxBR12/jlQUgL+X4RSew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zQlYS4jYWlEJYvBZMulWZ/caFRPGziW7zt6B8hCEaXA=;
	b=bKOhSseoRiorZzCCj2eJrBrvjtj43ejj/xfu0+1C+Y6jFjmKa2JfowxhHRgwFX+FnpAp
	 ARI7OQQ1tKuoEdZiNN/9vMipku0/jw7/hIP2b8F7SlQBulCwa139kTNJ3kPxe72Uc/vLN
	 aHosEwuepFpxrDO9t73Bka6j7uEMjM+eGNbUVKQB9oWWx5EExadYLGR4xHuT2z2R43ZII
	 nu2cdeYgSEJsplAHMQBCMFA9CNM9C/y6UShsRWbLapVKd7yDAQ4WW+dXiA1nG2pS6xGOn
	 Z/Pa+UDyu0bPDO2+fGj0V+toApGYD5u32LldujdNEZaiRv/Rxf7YlciR6Tbrs84atdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSjoTgdp;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EE6606A684
	for <linux-trace-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EE6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CSjoTgdp
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f2c0fc62b7so217599f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Sat, 02 Jan 2027 02:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798886769; x=1799491569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQlYS4jYWlEJYvBZMulWZ/caFRPGziW7zt6B8hCEaXA=;
        b=CSjoTgdpYMVw0x/jjxvGuCD7RaLFFFCzzFB9zpPfUclxrQQrqxxgsDo/yJxOhQ8xjD
         EuNvH6QXuvJms3/+VYZ/oEm9oCx8eurbWQqVXgJl0q37ViM27ey8QZjwjUmFMCP7mvUu
         +ZpojhpTf8Qu5rO/KCcznBiOaabobSsQq+CMhs0a929AdI4giI/bstQV4NlJndKKSYZY
         B3S7JWXUOcvidRYaxiFHH72t0XaZptx3Qz3gBvjSxOVF0h5W9Z6/5U0xi4ATntA4E2mN
         NRyHy8j97vbkOCddNt3yfucrl720Pv5tUBLO8f2TfB6YALGT0jB0Ekr961Rv+vEwrZwQ
         j8ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886769; x=1799491569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQlYS4jYWlEJYvBZMulWZ/caFRPGziW7zt6B8hCEaXA=;
        b=QLG6DU3fevFWWvJ/0prYzRuFsqFQrqyzOZNJ3hbuaE32CtiwiTe5jnJCrzrCMr4anI
         UWRUHv3EkvG1e6EEFSJaSWvf5WH9k+E3ZC3gkgK923UCdDl8Uren80P33Hour718T+tk
         G2MtxPHGGyRoebUjrJ2Y7X2m51JTMQtsiWBZ/uTK636i6bYrt30uLgoTrsXU/aJ275yM
         /GdECcjL+KYtyaCFnFnVlYJoF6VS7ETx/GyFWhTkdMdIDWaRGHmSQP8kQWFfzeVq86Vd
         o0pIvjTh0GBCn8i25T/7SFIZ297rGUDxi8hpX0ri6JAeBU6RujeC9hNEF+NyP6Evlf3H
         Ff4w==
X-Forwarded-Encrypted: i=1; AL+hErGxO+7x5ubGFfJzwZUBEckzicGK43Zecmq5DxJ0CkQ6xCpOTeXtCVuwuxB3lzauG33nOomLHvBKxYdZ9JJMI0q3etA=@vger.kernel.org
X-Gm-Message-State: AB4q+uErvtlAL+4s8peQnq8jszTArWVtT5VDByir/efimLctmuHwNFfJ
	IEl/NEmdnUU6KgLpSVSSGfkPcyAi1cyHgLLj++MgOkS8YuaI0xJQi7fY
X-Gm-Gg: AZFdTZd0E1OcsIKaOwCkZ9kGOH7ghSkN0wz4FCnGHur0viernnpD4mru6QknWvxSPfv
	JihI16g4BDE2H+ZwslGVVEEkH7sSu0aFOSz3EVCFzp0kfZi/SR2RCJVZc9O8z+gJYsBKzuwo+mO
	kkUHepLD8ogJ6k1x1dKbwpOk2W0KxI6bP/+TUABiYoG/ZP8lS/m7U8GrZTqM2AnRlMTxtNaXpSI
	dmqiGzYPHd77n9tSSRLI7gngdSNZOYRsYKW/bJTu2CE3DflWDECAWYeW6cuL6Jvn71Ok0Y0Ik5s
	pWpQRmAb57oIyzYxn048+AX8RIJjmPwd73AViJ7BVXDM7V4P0t10BEgehRnsXJrJd60yNqhH0X/
	mFVGsTA2jIL1sMRYkqA49mwwRsCV7HQoyYORr6cBbblkscrpniForIf75Y779ONM+uQgKSQA1oI
	Hc2aIl7J3giURug4dOHNss5G6dR+zD6DXf+MxW0qM4ciUa8vsoFHWuV8pjLOxIahL+gfkYLAs9b
	dTYcWqFXHy8yUq8dm3B3p3OyEbK/s/Xk8/80RhnIqtjhDvtlghMFG+36UCpkRQbirT+6sTX2t0Q
	W/C8wkFKL09VdGkJjOANyEYaS/msT6mRbBQnuVHww6rzcl8mEgAt+zWVKCXoeGMvpGMxMpfT4ip
	tBaFT2Wip8+oHREkW634V8Dy7PvXeAqvFXew=
X-Received: by 2002:a05:6000:18a3:b0:4f2:88f1:d1bd with SMTP id ffacd0b85a97d-4f288f1d47cmr2810022f8f.37.1798886768676;
        Sat, 02 Jan 2027 02:46:08 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm63917276f8f.45.2027.01.02.02.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:46:08 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	vdonnefort@google.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Take a snapshot reference per function in func:snapshot
Date: Sat,  2 Jan 2027 10:46:05 +0000
Message-ID: <20270102104605.68741-1-devnexen@gmail.com>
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

The snapshot command takes one reference per write to set_ftrace_filter,
but a write can add or remove several functions. The count can then
underflow and warn, or leak and make mapping trace_pipe_raw fail with
-EBUSY.

Take one reference per function instead.

Fixes: 180e4e390978 ("tracing: Add snapshot refcount")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
References can still leak if ->init() fails partway on a counted probe.
Sasha Levin's pending "ftrace: Free only the new functions when ->init()
of a probe fails" fixes that.
---
 kernel/trace/trace_snapshot.c | 55 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
index 1d1edebf6f3f..dea4b5a29f5d 100644
--- a/kernel/trace/trace_snapshot.c
+++ b/kernel/trace/trace_snapshot.c
@@ -897,11 +897,36 @@ ftrace_snapshot_print(struct seq_file *m, unsigned long ip,
 	return 0;
 }
 
+/*
+ * Each traced function holds its own snapshot reference. The caller of
+ * register_ftrace_function_probe() has the snapshot armed, so it is already
+ * allocated and the buffer can not be mapped.
+ */
 static int
 ftrace_snapshot_init(struct ftrace_probe_ops *ops, struct trace_array *tr,
 		     unsigned long ip, void *init_data, void **data)
+{
+	spin_lock(&tr->snapshot_trigger_lock);
+	tr->snapshot++;
+	spin_unlock(&tr->snapshot_trigger_lock);
+
+	return 0;
+}
+
+static void
+ftrace_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
+		     unsigned long ip, void *data)
+{
+	if (ip)
+		tracing_disarm_snapshot(tr);
+}
+
+static int
+ftrace_count_snapshot_init(struct ftrace_probe_ops *ops, struct trace_array *tr,
+			   unsigned long ip, void *init_data, void **data)
 {
 	struct ftrace_func_mapper *mapper = *data;
+	int ret;
 
 	if (!mapper) {
 		mapper = allocate_ftrace_func_mapper();
@@ -910,12 +935,16 @@ ftrace_snapshot_init(struct ftrace_probe_ops *ops, struct trace_array *tr,
 		*data = mapper;
 	}
 
-	return ftrace_func_mapper_add_ip(mapper, ip, init_data);
+	ret = ftrace_func_mapper_add_ip(mapper, ip, init_data);
+	if (ret)
+		return ret;
+
+	return ftrace_snapshot_init(ops, tr, ip, init_data, data);
 }
 
 static void
-ftrace_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
-		     unsigned long ip, void *data)
+ftrace_count_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
+			   unsigned long ip, void *data)
 {
 	struct ftrace_func_mapper *mapper = data;
 
@@ -927,18 +956,21 @@ ftrace_snapshot_free(struct ftrace_probe_ops *ops, struct trace_array *tr,
 	}
 
 	ftrace_func_mapper_remove_ip(mapper, ip);
+	ftrace_snapshot_free(ops, tr, ip, data);
 }
 
 static struct ftrace_probe_ops snapshot_probe_ops = {
 	.func			= ftrace_snapshot,
 	.print			= ftrace_snapshot_print,
+	.init			= ftrace_snapshot_init,
+	.free			= ftrace_snapshot_free,
 };
 
 static struct ftrace_probe_ops snapshot_count_probe_ops = {
 	.func			= ftrace_count_snapshot,
 	.print			= ftrace_snapshot_print,
-	.init			= ftrace_snapshot_init,
-	.free			= ftrace_snapshot_free,
+	.init			= ftrace_count_snapshot_init,
+	.free			= ftrace_count_snapshot_free,
 };
 
 static int
@@ -959,13 +991,8 @@ ftrace_trace_snapshot_callback(struct trace_array *tr, struct ftrace_hash *hash,
 
 	ops = param ? &snapshot_count_probe_ops :  &snapshot_probe_ops;
 
-	if (glob[0] == '!') {
-		ret = unregister_ftrace_function_probe_func(glob+1, tr, ops);
-		if (!ret)
-			tracing_disarm_snapshot(tr);
-
-		return ret;
-	}
+	if (glob[0] == '!')
+		return unregister_ftrace_function_probe_func(glob+1, tr, ops);
 
 	if (!param)
 		goto out_reg;
@@ -989,8 +1016,8 @@ ftrace_trace_snapshot_callback(struct trace_array *tr, struct ftrace_hash *hash,
 		return ret;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, count);
-	if (ret < 0)
-		tracing_disarm_snapshot(tr);
+	/* The functions that were added hold their own references */
+	tracing_disarm_snapshot(tr);
 
 	return ret < 0 ? ret : 0;
 }
-- 
2.55.0

