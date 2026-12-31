Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686676;
	b=wU7bCLiRzEWMyOAOH+J0/XBEhStcXAUB38B1vSLq+4mupi1SJSa6HBxhTsLlHAaNYaX2
	 B+dxCqLfolXrrbpP71kAgU2gBAeURrgefS1+Eqej+iZ/xBSLzHMQ+tBtguGHBqHcY2vML
	 oay7mcWE5apfoWueY07G/uHBv3r+PIB50el11klVxoBfUTEHD0j/ggqRWZb16ljY3OYq6
	 5Qo5pjQKjU1/Shwr8tBZfJ0/R22pLrGc4J9XGHMKFSqEr6N7IHUmppIWaofDjI3ySy5sb
	 MuOcFGw8ewqqKbV/liPdFrViYUOIGn5F2PgLVtZGx+8Mn1R+bN0AhH8Ic5YJxsjOOdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ck4ZoL1QxdqNiFjOSR7Cbh9+BnAzonF0rfqwSjRSQHE=;
	b=qcn5bX2+5+kdHIIz5W3YbDMAZczzS+9QOWaY2c9Cdf1BUTSHZ1GbHVetDUGevdFzka/s
	 RDolEEPgNnUegMSemUFypPim7KnIg3HKOXPRbaaZu5VpZe3Jf+3mh8/U2H9zGgxys1IiU
	 xxWuACI9TJ1+B6RnUplm7etv2EJcketNqx2z3VDUfhzKlqslzbb7GjOi5TxMOOk3YX4mA
	 VuX4hwiOvTw7P4+lzCJMWi4gTP+JEzaeZuihVTQTIY4YtlcOw1sgJLYklWhNfN+6564Vj
	 GovziW0LuHshVMzSDNVS1hf9QnbuOQ4e7s5DbXASQBIOeuqsgEDV6FUW8ncJR9cQ0rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OrE3/Vx0";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1698606A683
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1698606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrE3/Vx0
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f156ce1844so4455556b3a.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686675; x=1799291475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ck4ZoL1QxdqNiFjOSR7Cbh9+BnAzonF0rfqwSjRSQHE=;
        b=OrE3/Vx0Tqa7ZXc28rkGc9ge5nGVsoigHXoCanjVQ4h8UPEPW882CzKiYVApLeLfJh
         pbh90KE4pOJV3PNWqxkV7nOVibqhH7rX0U/RCaf1Gbi68XxQFIVUB6tIwCjO+tX/33gh
         VD3VJEmMK7YPW3lNEx4z/yVkLOvxFs0Lqerj0AVkQjaC3kNiT21pRw72SCHmi1ng6G+a
         frGI47PDhZX/aQWPlNvGxPQbQnHx5KAJUdqCjLZ3JvvGQxOfBOD74J4rCfq11pJStg1c
         RbKY34v73KJcLCPnJVjYKDLR1ryGLzf5S3xeT4powWXCbHKCUm6Ur4ZSpD8AM9xQ9WGV
         ofVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686675; x=1799291475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ck4ZoL1QxdqNiFjOSR7Cbh9+BnAzonF0rfqwSjRSQHE=;
        b=vRxzX8z1nrFEVKlt3TgNB5tespGx5u/DKkV2J73lj6EfEVs6LWxFIAkzK/EtI6Whra
         GgA9b8+mX7H16qJFFsMzfcm5zn97TDRi0dTCaPBTB8bEdoQN53aFqk+ISRAYh/cIgnGl
         jTeS/j5haHJaiHRUjmTlINVAgZaprZa7EMOIM3GLEAGzUSpPcLoHb6VkEONx5sxROolV
         9nNNwgo4VVx59kFZkDNPsjLHh5UPOgl/tUxXsUhh6SsaXpEZNTsOybHyeiss20mt2d90
         s6hY3xYQ7BdngNKBLTgX/jvgLfTZ1rnx1t2LQ7yReV6Tn7KbokFWc6zvm3FFFKF7k5Wp
         xP6w==
X-Forwarded-Encrypted: i=1; AL+hErE04N9x7EdRA7RYpnvE8S4Nq5J2fVFUOr7nnJrnJIXwz7fff933tZzDUNg6Cjdxc6jiIgym5E0T0EWlNwhrurksWP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYj2CkPhLxm7rClgD1ECkfo6YH16it2o8P2wuvMowZyDV+3+z3
	bZ3byAoOLCzHuWXG55i9Crx8sC31EbmkfQfBAgncL3ocQnElazpoCvHE
X-Gm-Gg: AZFdTZfPnc2u+JLpCr12bVxdeRnqgIuHx6EiWRhF7eipHyqVcn0STnp4NJeGrlgK5+S
	O8cPVBDPQ2x8PHaovRVC4FAQWovpbOLA2fmd2oADXNX8eunerOKbPXuOBIxCRuQ/7XxO2+JjqUo
	rZx+ZGDmZT7R4fCIUlZ2oCi7SiGWgTrH7XanZEqvstgSpmOoT9rnl0K/Sm76ZZtkngaeeJHpYDh
	nZ/bgMDNZHkdNbOE+1+wmNrjmKv5DgxeeFWhlzXV+L42lP6JwSwe+AIp/2OcXtFCaKzJUc9oyXi
	Wm5MTPkv9OFRvtjHUkpJhv4nz3gVHf6XNMFDyneS7LaoYBeQpGONZ6NURULnN9XqO5MVeFwhRpr
	D+Y1agpsr29P7G+Q035YbGfyOlByn4ceMUrKanaqxxqOpFuQuGsuGtN4KUc1kvy4xjry+YPK3zv
	QbtjUuNsAThBbgziHveXyeJtNgvxkE6pmff8kcgVv8PMJPDATAvf0oVqi0gCZH/2r5G4L/3bNAq
	iW9zhnzhVTuRuVCEaT12t6rItxN/HFv5gIQJeYs4XJAWKt87qyGC2t0AjZ4ba06c0e6Yzx9B6cD
	4LR5ssaeyJz4CWGIZ2FRRA3l54nGhk99zrkGooUSYzIMwq74SFHtBgULB7C8T0H8l9fionIHf8z
	N1p6FurbraA==
X-Received: by 2002:a17:90a:ec87:b0:3bb:f37d:effd with SMTP id 98e67ed59e1d1-3bbf37df437mr15039014a91.19.1798686674939;
        Wed, 30 Dec 2026 19:11:14 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm31537660a91.0.2026.12.30.19.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:11:14 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] function_graph: Check the depth limit before matching graph roots
Date: Thu, 31 Dec 2026 03:11:10 +0000
Message-ID: <20261231031110.515885-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Two function graph tracers can share a call depth but have different
function filters. If one tracer accepts a call, the other can first
match a graph root in a nested call at its depth limit.

For example, set max_graph_depth to 1 and set_graph_function to
__x64_sys_dup2 and ksys_dup3. Trace ksys_dup3 and __x64_sys_fcntl in
one instance and __x64_sys_dup2 in another. A task calling dup2() and
then fcntl() can leave an unrelated fcntl() in the first trace.

ftrace_graph_addr() sets TRACE_GRAPH_FL for ksys_dup3, but the depth
check then rejects the entry. No return callback will clear the flag
for that instance, so subsequent calls look like nested calls.

Check the depth before changing the graph filter state.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 12117f3307b6 ("function_graph: Move set_graph_function tests to shadow stack global var")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
 kernel/trace/trace.h | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 748cab355b..1d81b365fb 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1218,12 +1218,15 @@ static inline bool
 ftrace_graph_ignore_func(struct fgraph_ops *gops, struct ftrace_graph_ent *trace)
 {
 	unsigned long *task_var = fgraph_get_task_var(gops);
+	unsigned int max_depth = READ_ONCE(fgraph_max_depth);
+
+	/* A depth-rejected entry has no return to clear TRACE_GRAPH_FL. */
+	if (trace->depth < 0 || (max_depth && trace->depth >= max_depth))
+		return true;
 
 	/* trace it when it is-nested-in or is a function enabled. */
 	return !((*task_var & TRACE_GRAPH_FL) ||
-		 ftrace_graph_addr(task_var, trace)) ||
-		(trace->depth < 0) ||
-		(fgraph_max_depth && trace->depth >= fgraph_max_depth);
+		 ftrace_graph_addr(task_var, trace));
 }
 
 void fgraph_init_ops(struct ftrace_ops *dst_ops,
