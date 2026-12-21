Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847625;
	b=YiHvyCWm+R+JCSTUf4OzYVP+RG44PaaGpKd0nReV9BvloP2DUybnGefR4ukTlX/naY4e
	 JRt/BDK/P+S86+B7XtY1Hy3cUWpi+MDa1dKFqxZ95kuqgVGzKKMVgieQKSmCJ8GIVExFx
	 bhlG9xFqwL42wtzkwf7rDk42hplD2Th+iRZCNlktUcOgMeYiig297/5zKY85fJs4b+ZQb
	 AOGxdKfbgTnSvMA0Xk+dwMGuF4PYGEyzsmfneSHVGPPZM5xxmz3r9zSB4avtL1jDqyXKp
	 rekg3YIWJI/0U9m3WI49uHbJQHhidzKZzI74R09BTQqwcGAwnsHOPnU0JjY7Qi0mb2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9LfF6UlkedNjAxpAf1njV/NMs5IJkVlB3hOBTq/MlfQ=;
	b=VoSdhGi17FWiqRk+OW2VY26oBuTzqxvd/coG+uVdICOHMD90PBhssu0sV8SYXYYypiEV
	 K01kzYXw/f2f2/IIFOOj6Mam30yzHANy24+VhXOGu/UUHg4p94rh146vGMPe9QJkm87LD
	 8hdpB4sK+jGbSOlmUjcZvXYqbP0786/Mmi0AbWy38TPE71s2LzEtc3NV8wfl9AihK9kAw
	 6EGIt5XXJCI8r7a+OnFZeCIuQv3Vw9fyOoAv1sur8koNafsqR5jRigrGRcktquIvmMzr3
	 o2Q7cNDm02q32iFfTMpLXGtZWxwlpQRz6x1v6difZ+ITZvXPjyEg9iNmYBRsApVRKnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GseokJeB;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500F6606A31A
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 500F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GseokJeB
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862b2e1885cso5733426a34.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797847624; x=1798452424; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9LfF6UlkedNjAxpAf1njV/NMs5IJkVlB3hOBTq/MlfQ=;
        b=GseokJeB7vW4KlfY2sejSSbfuaH2XJwLZli6JsfXL8es+p6DfUXIoknDP/0XICbXG3
         xtmJ1Wes29YWNffzIugDOH3CwyxW/E3B3O5/vDab8LO99/dPDWYtRlRTR6uXQ54yIc2C
         wOFUnWFvyYcT00hKWRPSnAluv3FVzri8rM8MV0AO07oCJtnvAhYcxA+qn1icFt8GOZ4k
         w+EABzcNxI91qPMn4g8PdGgZOEJJw2ZlS1++R3bXjIzpG/9WhFbdhXBGLIFQz2e9c0/I
         xVyR92VakQCKelkxs7N7NaTO9N3TYsFkvj5yYSyzMSl14SrrIb1HUTs15scQdxAsoX3c
         Cx2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847624; x=1798452424;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LfF6UlkedNjAxpAf1njV/NMs5IJkVlB3hOBTq/MlfQ=;
        b=AQQuMrEeFF80Q73zXb27X3QUoQR7OkB7+EQGZLx+AYFb0c8oEw4nzGu3CGkKxECR6+
         qTNze683As8uPCC5lsWK/VviCRWBdWWCB0+mlp3qVrhpH2RYBItjQClEyLBFQBc4r3GC
         LNx+7cuMsSH0lb+8rYHxgUe/ae9eRLupNQ0qr04b6ZqRDtySf5WtUI9RfWKKIhsKZSpJ
         VEpeOzVrZclJsrWvleJDN4POvf9M7+hvPBSs0hMhjbtgbszh2+L46qH8lHJ6GJB4hsMu
         3mkR40BeH8HbuebU8uXeFBWUF0zZLxseDadVWVBGGuetIQGhW0o/9PTJctm2o8VEG23O
         A8bQ==
X-Forwarded-Encrypted: i=1; AL+hErG2KZzq8NEx9gtNhV6N5sOt9kirMWiW1dMwHoNQy1oNCEXAgC7DIuM0ZyjWkhz1MYgQfGdY0xVJ+XOZm2/gzTyzQNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxCyFqY1k1legrcwSwfMrh1RFoCHwAhKnXVHVRKOOGd9IjbB8z
	1cp9uYCAHKDuSs6WjpblE9IWmMIx5iuYiseS37MRztNV5qmKZk6svUpwkM3FDfQQw2PeOMeGnqs
	YtdjqfvlBYHPWBAITTDvlueQ55dCQnA==
X-Received: from ila17-n2.prod.google.com ([2002:a05:6e02:5211:20b0:54f:e619:7008])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2381:b0:571:4730:b379 with SMTP id 5614622812f47-5856d846f62mr4873545b6e.44.1797847623902;
 Mon, 21 Dec 2026 02:07:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:07:02 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221100703.2134264-1-zhenwenliang@google.com>
Subject: [PATCH] ftrace: Do not free the instance ops when fgraph ops
 allocation fails
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset="UTF-8"

If allocate_fgraph_ops() fails, ftrace_create_function_files() frees
tr->ops but leaves the pointer set. The caller only warns and keeps the
instance, so removing it later uses and frees tr->ops again in
ftrace_destroy_function_files().

Keep tr->ops on this error path; it is freed when the instance is
removed.

Reproduced with failslab on the allocation in allocate_fgraph_ops()
during mkdir of a tracing instance: rmdir of the instance then hits a
KASAN slab-use-after-free in ftrace_destroy_filter_files(). With this
patch the same injected failure is harmless.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 26dda5631d1b ("ftrace: Allow function_graph tracer to be enabled in instances")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 kernel/trace/trace_functions.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/kernel/trace/trace_functions.c b/kernel/trace/trace_functions.c
--- a/kernel/trace/trace_functions.c
+++ b/kernel/trace/trace_functions.c
@@ -96,10 +96,8 @@
 		return -EINVAL;
 
 	ret = allocate_fgraph_ops(tr, tr->ops);
-	if (ret) {
-		kfree(tr->ops);
+	if (ret)
 		return ret;
-	}
 
 	ftrace_create_filter_files(tr, parent);
 
