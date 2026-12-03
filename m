Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324429;
	b=OvcCH8Mjg79mv0+jSUcqyydxHnjXbNp/nbvyuTmU8X2u3Ldv9u6kVP+CYHDfYmFp9QJi
	 uyKxhe7VX/LXrMYyCDdyZ4sRq9+XINkATO/QEproE/UEZitdDk/+8KMvhZ3nyjr5WcFMu
	 5g+YjcBIVtY0abfr6FFuxsJEogROEnV4ZWvqi4xn878sSMX3Tylskr/FjplwU85evgy5e
	 zPkBwoNJ7sSPvRURLU8qh9OsDxAbbstF8WLAbXhPvCbiDz/aCbB0wESXE9yHFukZhCSWI
	 qJxqeypniTenorBOqJeLTPpCjP19c7DxsHStpW8+Db5MgTYcMJrHOHGnqWQInJ59OFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NcKqMRHE11/uvKvpiglLiHWCKyUjDr2GuG2HoDs3guo=;
	b=x3jE8hvH2ziRasCBHcuz95jFe3F0+kW0KBgTeBAxy9eUF0XG+Dl8EiHRRI1SDMk75LNL
	 ACwLPgmm5v04LrtpCP26U3fggPZIHA2iufvgfj5CYheD7vQhmdRUv6U6F85zZas3n36GV
	 +MB0ig5Qs1g8p+1xflPqPIqCWa30Petkd4GXn2tvXXkU46NB82zSNkIZSn6/Uc8E2PgnC
	 dlizFFEWNPoBX1ZLBaJmOMqCmvmfKJKV1y+s2GoXv+RHP03Dc5LF7xVCsDmhc1BpBRLxo
	 g7makEVvFAf/v55QYRHjGQU7kA07r5XXzYxcmSb+mhbnlDmqXrvO3lPtyh7x2UGZB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iIx5AmUP;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B4360A3815
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B4360A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iIx5AmUP
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4903fc8537aso120131f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324427; x=1796929227; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NcKqMRHE11/uvKvpiglLiHWCKyUjDr2GuG2HoDs3guo=;
        b=iIx5AmUPKsdKFmc+tlS6khPUUM8WtgDKdpe4yKyl6gb77Q54E04IIicSEAXk7JZPGn
         bFdsAc8wPIVSHqmvB0+wE+XhqmE44cBf+UgvYfnO5cH+aOv5egavIjFcGEiSa+FwyYLm
         uSudwl89bq5KJ2w3l5ENzBQWs8RTDK7B1Y0pVPexfWCEK9tjCSlO8OxG/8egyroIsk9G
         nVYUnrQcwNImBi3bL6NOzDQCqg9LfuxNpCw6aWSatlJE30muuTnfZucT467ydPVmw0AK
         MU6GD/0nR6VblsNOE4SW1Tq9k9tNUmNNyHkwuTBCWbmr+pBbiDR3XkVRnwih6e5J6AYl
         adsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324427; x=1796929227;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NcKqMRHE11/uvKvpiglLiHWCKyUjDr2GuG2HoDs3guo=;
        b=FWV9WVTrOOoNtyw8x33afVysVwiDfd4wpM+cQ7qxIZA7th6MODqtVSrh5WTMJpKD14
         SUq0Bh1jAdetkINL6aKKJT/oa92+52xgyuD8JkMlTWWaMFLuh490tIy3u6nb+7CHT5EZ
         K97WDcAgN27xQZ2I3lLhM0gZGnKlI9hlwa9K/2UqmmhQBsHTUSS6iyd7DstC8t4ycREu
         nLcpflWwWZybtUC24CFNnSN3coEJ/rfv7WbwiJkzXjeagYoiD4znqrPVd9JvczKhAkVL
         R3JpMgU3xZ8zbPL6j3+n8KXdPgkSVs1zQ5jNB3QUZgoqDEDV8CEUrWJLFb6iTq+cvC+u
         3+2A==
X-Forwarded-Encrypted: i=1; AL+hErHSQIBJkH1ZMnoI3F7vT15qkKXux6mVCTnxvo+4W06qhT1rmFAvkKPX3ehevOPvLTSv01vi0aaCF3fo8xim6GhpG0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sXTYeNGNkUMIF/akKONc/VvCED1521+/DRv82S6+HATolQkv2
	HlL9xj/1p3bt8e8mSJA5nP8rpPS+iXQ2g1lvDh9iC5k6ItRHIlTwiwuxws2Wh0eXf5sfgP9stR5
	rs6xvb748bKXyFR1aMdeKgQ==
X-Received: from wmqe22.prod.google.com ([2002:a05:600c:4e56:b0:4a3:9bdc:d7e4])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bb8881b52dmr799092055e9.23.1796324427071;
 Thu, 03 Dec 2026 11:00:27 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:59 +0000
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
Message-ID: <20261203190007.2431041-12-vdonnefort@google.com>
Subject: [PATCH v10 11/19] ring-buffer: Use panic-friendly locking in
 ring_buffer_iter interface
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

In preparation for allowing trace_remote to dump the buffer on panic,
make the non-consuming iterator functions panic-friendly.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/ring_buffer.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 554013a189b9..9b8b6133bce8 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -5696,6 +5696,9 @@ static void rb_iter_reset(struct ring_buffer_iter *iter)
 	}
 }
 
+static inline bool rb_reader_lock(struct ring_buffer_per_cpu *cpu_buffer);
+static inline void rb_reader_unlock(struct ring_buffer_per_cpu *cpu_buffer, bool locked);
+
 /**
  * ring_buffer_iter_reset - reset an iterator
  * @iter: The iterator to reset
@@ -5707,15 +5710,18 @@ void ring_buffer_iter_reset(struct ring_buffer_iter *iter)
 {
 	struct ring_buffer_per_cpu *cpu_buffer;
 	unsigned long flags;
+	bool dolock;
 
 	if (!iter)
 		return;
 
 	cpu_buffer = iter->cpu_buffer;
 
-	raw_spin_lock_irqsave(&cpu_buffer->reader_lock, flags);
+	local_irq_save(flags);
+	dolock = rb_reader_lock(cpu_buffer);
 	rb_iter_reset(iter);
-	raw_spin_unlock_irqrestore(&cpu_buffer->reader_lock, flags);
+	rb_reader_unlock(cpu_buffer, dolock);
+	local_irq_restore(flags);
 }
 EXPORT_SYMBOL_GPL(ring_buffer_iter_reset);
 
@@ -6414,11 +6420,14 @@ ring_buffer_iter_peek(struct ring_buffer_iter *iter, u64 *ts)
 	struct ring_buffer_per_cpu *cpu_buffer = iter->cpu_buffer;
 	struct ring_buffer_event *event;
 	unsigned long flags;
+	bool dolock;
 
  again:
-	raw_spin_lock_irqsave(&cpu_buffer->reader_lock, flags);
+	local_irq_save(flags);
+	dolock = rb_reader_lock(cpu_buffer);
 	event = rb_iter_peek(iter, ts);
-	raw_spin_unlock_irqrestore(&cpu_buffer->reader_lock, flags);
+	rb_reader_unlock(cpu_buffer, dolock);
+	local_irq_restore(flags);
 
 	if (event && event->type_len == RINGBUF_TYPE_PADDING)
 		goto again;
@@ -6564,12 +6573,15 @@ void ring_buffer_iter_advance(struct ring_buffer_iter *iter)
 {
 	struct ring_buffer_per_cpu *cpu_buffer = iter->cpu_buffer;
 	unsigned long flags;
+	bool dolock;
 
-	raw_spin_lock_irqsave(&cpu_buffer->reader_lock, flags);
+	local_irq_save(flags);
+	dolock = rb_reader_lock(cpu_buffer);
 	iter->missed_events = 0;
 	rb_advance_iter(iter);
 
-	raw_spin_unlock_irqrestore(&cpu_buffer->reader_lock, flags);
+	rb_reader_unlock(cpu_buffer, dolock);
+	local_irq_restore(flags);
 }
 EXPORT_SYMBOL_GPL(ring_buffer_iter_advance);
 
-- 
2.56.1.915.g69d5ec7298-goog

