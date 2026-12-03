Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324423;
	b=Bfzvy34Dyg/AWmLFQjMHpn2Weo7AKP3PFhqUms/zRdbxCaTqiRFf+NbQOR70VFlHJ+ei
	 Weogksv5ouCEsTz7m9K3SKrRPdpIu2MjGbRMiQBCk6aBzV6/myPl0JS8GToCQUCxMUSj+
	 MoqDTrlNpDvrqwA91873QjSv57tCTMVilqXw0Z+I/yOE3AfMjD8fo/emCZutn1SAE1nY6
	 w5dgp55B8kpt770OPqq6mWKkT2ZsQfwNdnW7ueb8hNUWIPzdKWDMKO38H6k/qTFpibpnO
	 uCzgpdV3bqharbNzc4E6Pi/DnlIfqmUtCTyoI9ozNImIeZH/2nOX5aKoZ9cUxNNzl3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ELLyz0RccPIEvcjik5mB5QADRJz4BvhZoGfliCaHSs8=;
	b=zZ/jwBmUcNwlzpU43zNX1m9I19bN3xc9vfRU8aGBJtcLQfZfQKFFSBjgg9c13Lt+Dyu0
	 DAviXvJtqBOCuGOL/hZNW232/F8mNu670rZwob8dfk7lQ4im54uqRGxeAtqnWVeOonNil
	 rQ7FKuZ0832Xb47sUF+a8cOYcNjb9BboBm2A1ZSIB/gnUebGrO0qCQRYHEh3YAKXuVR5c
	 nv33EjXIKhbm9E/xzVZaXAg1nZxn5BDPPeINEXQou+ixqIE6YOTEgRWWgdUS/oJlGUidZ
	 uCXn1u6EUUAQMo1Lzb8GNEnXVsvsifr2FbLsEbNqpD4pNHNoHm84sLvxK/TsWKHReyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HOTMMywM;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3E1606A68F
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E3E1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HOTMMywM
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4923b9fdd43so124598f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324421; x=1796929221; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ELLyz0RccPIEvcjik5mB5QADRJz4BvhZoGfliCaHSs8=;
        b=HOTMMywMY/ynbcwzVQeq9hd2HX9A0p7Th22M/5bDS6BXLDzgHN3x1JWkGsuNSQOZYh
         g14XB/E6GSOd49zhiaCfrEjN3GdpNhiPSyAElQ65TgNhXR4ux/Qm9IeBUXGbz760arTe
         oTzGacbr4YM0DXcnkR0uD7/oDGNTH4v3q/CSBcSqB9q3ys+Hm1itaTrDsxysNOKsbzOd
         JNcZ+2M1FMJUAOps0QL+XwD11kS1y+5GpCuNiphsGi7hET77Z7r+K0wxfmeU1OB37Kvb
         b2S8J1FU4h7+JThWRyflxEAZPh75s3ZBixpb5j+NlvVQa7X0/c5hFGrGbXXkpQfsOY5e
         Zeew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324421; x=1796929221;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ELLyz0RccPIEvcjik5mB5QADRJz4BvhZoGfliCaHSs8=;
        b=0EAeeIo6n6M8XOTr++xVgIoDPPeMzJEWbCZoWHb6jHPR/1Kly03hX42sW7AAwbbwUJ
         v4YJxpUHpdNoeWU5ebMguv4oTPWaBzfAo81/1MgcETgg54CF85nDrfjrOVf9liOyO3hz
         UhBrcytzw3VPlYtFRqtwpxmghnULnxHx3WV21GIRMWUixCUlSoRUUBOwSNgkK6TxUqPM
         t8H2G+hKlK2MAVlGltVUjFBng/S+7S8WX1nd1Ov/VyAwvyT+b1H1i0DYptGnFCMm47Jm
         KsIGNU2vF9lwa6kR3d3rTP+ZP7t4pa/q7kpzf0OmGVm3J0kOryczqGBELwGxi/QAtQRu
         IDaQ==
X-Forwarded-Encrypted: i=1; AL+hErGkFAKQUGDbFCQAwUxpmciWKlf4RyS4xwVryCSXNeOEiBXeH+LR48n5scJ/N2uzdXRQO6cW5mL+qHPxkXEPy6/Pp5M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PzSBNZrXglaJS+LmoMsu41DggCXReXPZXcKD1Hux0Bcxn41qm
	M8agenSSppSZJ+C1Er61ls8lCpiYfPFzggtMVO+BV45k4kWa6DignMo2rdqm7Hz+Y23s8FaUfAT
	10f9E3eDgTBq0tNuIaAG8+A==
X-Received: from wrbdy13.prod.google.com ([2002:a05:6000:e4d:b0:4ae:bb3a:d06d])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e012:0:10b0:48e:3697:708d with SMTP id ffacd0b85a97d-4abb0d51ab2mr61891665f8f.12.1796324420357;
 Thu, 03 Dec 2026 11:00:20 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:53 +0000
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
Message-ID: <20261203190007.2431041-6-vdonnefort@google.com>
Subject: [PATCH v10 05/19] tracing/remotes: Annotate remote shared fields with READ_ONCE/WRITE_ONCE
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

tracing_on_show(), remote_event_enable_show(), and buffer_size_kb_show()
read remote->tracing_on, evt->enabled, remote->trace_buffer_size, and
remote->trace_buffer without holding remote->lock, while the
corresponding write, load/unload, and cmdline functions modify them
under the lock.

While this is unlikely to cause issues in practice, annotate these
accesses with READ_ONCE() and WRITE_ONCE() to keep KCSAN happy.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/trace_remote.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
index 6e514e78392f..d85f00b6a60b 100644
--- a/kernel/trace/trace_remote.c
+++ b/kernel/trace/trace_remote.c
@@ -65,7 +65,7 @@ static struct dentry *trace_remotes_root;
 
 static bool trace_remote_loaded(struct trace_remote *remote)
 {
-	return !!remote->trace_buffer;
+	return !!READ_ONCE(remote->trace_buffer);
 }
 
 static int trace_remote_load(struct trace_remote *remote)
@@ -86,7 +86,7 @@ static int trace_remote_load(struct trace_remote *remote)
 	rb_remote->swap_reader_page = remote->cbs->swap_reader_page;
 	rb_remote->priv = remote->priv;
 	rb_remote->reset = remote->cbs->reset;
-	remote->trace_buffer = ring_buffer_alloc_remote(rb_remote);
+	WRITE_ONCE(remote->trace_buffer, ring_buffer_alloc_remote(rb_remote));
 	if (!remote->trace_buffer) {
 		remote->cbs->unload_trace_buffer(desc, remote->priv);
 		return -ENOMEM;
@@ -113,7 +113,7 @@ static void trace_remote_try_unload(struct trace_remote *remote)
 		return;
 
 	ring_buffer_free(remote->trace_buffer);
-	remote->trace_buffer = NULL;
+	WRITE_ONCE(remote->trace_buffer, NULL);
 	remote->cbs->unload_trace_buffer(remote->trace_buffer_desc, remote->priv);
 }
 
@@ -136,7 +136,7 @@ static int trace_remote_enable_tracing(struct trace_remote *remote)
 		return ret;
 	}
 
-	remote->tracing_on = true;
+	WRITE_ONCE(remote->tracing_on, true);
 
 	return 0;
 }
@@ -155,7 +155,7 @@ static int trace_remote_disable_tracing(struct trace_remote *remote)
 		return ret;
 
 	ring_buffer_poll_remote(remote->trace_buffer, RING_BUFFER_ALL_CPUS);
-	remote->tracing_on = false;
+	WRITE_ONCE(remote->tracing_on, false);
 	trace_remote_try_unload(remote);
 
 	return 0;
@@ -250,11 +250,12 @@ tracing_on_write(struct file *filp, const char __user *ubuf, size_t cnt, loff_t
 
 	return cnt;
 }
+
 static int tracing_on_show(struct seq_file *s, void *unused)
 {
 	struct trace_remote *remote = s->private;
 
-	seq_printf(s, "%d\n", remote->tracing_on);
+	seq_printf(s, "%d\n", READ_ONCE(remote->tracing_on));
 
 	return 0;
 }
@@ -281,7 +282,7 @@ static ssize_t buffer_size_kb_write(struct file *filp, const char __user *ubuf,
 	if (trace_remote_loaded(remote))
 		return -EBUSY;
 
-	remote->trace_buffer_size = val;
+	WRITE_ONCE(remote->trace_buffer_size, val);
 
 	return cnt;
 }
@@ -290,7 +291,7 @@ static int buffer_size_kb_show(struct seq_file *s, void *unused)
 {
 	struct trace_remote *remote = s->private;
 
-	seq_printf(s, "%lu (%s)\n", remote->trace_buffer_size >> 10,
+	seq_printf(s, "%lu (%s)\n", READ_ONCE(remote->trace_buffer_size) >> 10,
 		   trace_remote_loaded(remote) ? "loaded" : "unloaded");
 
 	return 0;
@@ -1131,7 +1132,7 @@ trace_remote_enable_event(struct trace_remote *remote, struct remote_event *evt,
 	if (ret)
 		return ret;
 
-	evt->enabled = enable;
+	WRITE_ONCE(evt->enabled, enable);
 
 	return 0;
 }
@@ -1140,7 +1141,7 @@ static int remote_event_enable_show(struct seq_file *s, void *unused)
 {
 	struct remote_event *evt = s->private;
 
-	seq_printf(s, "%d\n", evt->enabled);
+	seq_printf(s, "%d\n", READ_ONCE(evt->enabled));
 
 	return 0;
 }
-- 
2.56.1.915.g69d5ec7298-goog

