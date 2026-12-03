Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324424;
	b=yY3/iomQQlfG30GEJ7JUDvHdfwKTAL2/ucmFwye7MPiOu9fMmNm+cTDLL7bEECep63Cn
	 Xkxp6RddL8zqIXS2SVIrLwbA5kqyTxBxpcuPTyZApHfudEPE27j8crTKR2FYamBVJE758
	 pLezTaM9zd+qL0zKlHkCQ4u9k2AnIj368GwXzgLfFV1Y5+9n3qnEdZBv3eVmjWObuY2Tv
	 Fx3559G0ntxfbrrDeCDZnA53sNtPJAP2KO4RdUHE653MB5KAHDtSChQ5yq5RvTgj1j8qD
	 rFtcvOjOXSX6SQc70q6XwDmeoeQ07HDwV63gz+bnALyRLhY0oeTalp12vOnJ0vEsCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gONGv3gsH9fWhLfsV9WXqlNhlcgG6dOwTDMps18fivo=;
	b=Z4NcnZTA4aXGGwHsfummawnBIVlajE4fc9tVKFl+5xoeYEBbVJakRPz15Am9kVgPzY/h
	 2sZ0itaPkMCcbrxxCgLiX7vp0EBu63miHP+XnoYzUj/lIT+bSAub8B6ZItZsjxylVAjNB
	 YHPsZ+JDvfBN6mvKR+PV23W+VXYFP2h4HdrVVBCpWaE36ahF0ojU4RQTreknpL6uySMmi
	 3gVAKfAp72guW6cjVUl+sFZ2jWymsQP7vEVfsXIyttK7lvKy0I3pecpiJQ45fQwWSz8pV
	 jGGUUcTFOds+KYkfMwWafBNw6EnrKYSjuEBeTQYw50/NQRqrbY0H9hxfdu5/tmQE/Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nB22P8MV;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5A2606A6BA
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D5A2606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nB22P8MV
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso722175e9.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324423; x=1796929223; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gONGv3gsH9fWhLfsV9WXqlNhlcgG6dOwTDMps18fivo=;
        b=nB22P8MVk1TGkQXwLIjOHEyjkqYjw7rzfu8Xbd+7KbfBcA6c6G7fQe418k4RMpByCi
         CTia0h5PrdEznGw0kkImIB5h+1u242SkDRICixtrNpoaPIFCJNSK0DV2n4XEI57Z5smC
         y+0HmPVFCP8hZpk71R1fPOxqlRXWPt3apbWKuF0uFO7rNvOasdrk6N3GH9N4ykXm0FP0
         /t0a8Pe7DjMBvkhjYOAklOlCQ/9jXLbfN44XMxPYkVcLYa28nSd2qpa9mxze3QnGRTXR
         pEWit2pQ/xkjCClCq1eu3pTSWXwUcRiPnpro+JgTcM6AGCE3LscSvFBYKMJx/DENZ5A4
         Y/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324423; x=1796929223;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gONGv3gsH9fWhLfsV9WXqlNhlcgG6dOwTDMps18fivo=;
        b=OiHOwhtDHS+10yELI9cVv7kz1cYmdbheFvOTBHNVzq2/Lpg/C+qyT9mInfhm3mSQpm
         ONJNRwR37fYbwvUPK0nQZ3T7KpXCENSOkL4XQEVrGVEc/akKtkiRnHM/pUPZG/YFbV27
         T/9ONz02jE3EX+K37eSVcgl3k8twbDVjfbVcAeEh5FBB5lTCoqOCbXadMOTWhlbvbkmH
         ze8+CZl9dodOxa2P2kSIiAIRKJg5K/RFN5F7YHJJgSFUQ7TYJHryRWRVZKUfuzwYP7rL
         Vs+41H62eK60mI3ICVOHku4BqJbSf1Vkn+/YJ7tLi09iUE/tZtzahS+94mF2GMf7+v5W
         yP6Q==
X-Forwarded-Encrypted: i=1; AL+hErEyySwsvaHCkqHzwwCZqzcc4zYn+MbvfBb3n91Toetwjf9gs/X5HQ5bgAfNozIX6O0uaWnBw+Xxx9iD+JbglNgdW2M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VeRdL6kb2NawUspzLKJOwpwzb+uukOBtS8bTNQH+jqar22gzJ
	6TFWv7+iia2lwOBAg1NXM36XeIjmUHVp0tXPh970aMelhzc0SD0IMfM15Vz9JCXQ7qumIX2DjIv
	jHWJyRORj1yrPIRLgfJgyDQ==
X-Received: from wmbd24.prod.google.com ([2002:a05:600c:58d8:b0:4bb:73d5:ab38])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr840094025e9.32.1796324422524;
 Thu, 03 Dec 2026 11:00:22 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:55 +0000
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
Message-ID: <20261203190007.2431041-8-vdonnefort@google.com>
Subject: [PATCH v10 07/19] tracing/simple_ring_buffer: Add support for
 compressed length
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

The array length is the total size in bytes of the data for the current
event. It is possible to compress this value into the event header type,
which has 28 unused types, saving 32 bits for sufficiently small events.

The compressed length is expressed as a multiple of the ring-buffer
alignment, 4-bytes by default. Enforce this alignment.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 include/linux/ring_buffer.h       |  5 +++++
 kernel/trace/ring_buffer.c        |  4 ++--
 kernel/trace/simple_ring_buffer.c | 23 ++++++++++++++++++-----
 3 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/include/linux/ring_buffer.h b/include/linux/ring_buffer.h
index 649b2276b557..f0e2be7f5cad 100644
--- a/include/linux/ring_buffer.h
+++ b/include/linux/ring_buffer.h
@@ -67,6 +67,11 @@ void *ring_buffer_event_data(struct ring_buffer_event *event);
 u64 ring_buffer_event_time_stamp(struct trace_buffer *buffer,
 				 struct ring_buffer_event *event);
 
+static inline bool ring_buffer_event_needs_ext_len(unsigned long length)
+{
+	return length > RB_MAX_SMALL_DATA || RB_FORCE_8BYTE_ALIGNMENT;
+}
+
 /*
  * ring_buffer_discard_commit will remove an event that has not
  *   been committed yet. If this is used, then ring_buffer_unlock_commit
diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index a5a0adc934fa..554013a189b9 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -4146,7 +4146,7 @@ rb_update_event(struct ring_buffer_per_cpu *cpu_buffer,
 
 	event->time_delta = delta;
 	length -= RB_EVNT_HDR_SIZE;
-	if (length > RB_MAX_SMALL_DATA || RB_FORCE_8BYTE_ALIGNMENT) {
+	if (ring_buffer_event_needs_ext_len(length)) {
 		event->type_len = 0;
 		event->array[0] = length;
 	} else
@@ -4161,7 +4161,7 @@ static unsigned rb_calculate_event_length(unsigned length)
 	if (!length)
 		length++;
 
-	if (length > RB_MAX_SMALL_DATA || RB_FORCE_8BYTE_ALIGNMENT)
+	if (ring_buffer_event_needs_ext_len(length))
 		length += sizeof(event.array[0]);
 
 	length += RB_EVNT_HDR_SIZE;
diff --git a/kernel/trace/simple_ring_buffer.c b/kernel/trace/simple_ring_buffer.c
index 2dddaef638dc..c64d05d5686e 100644
--- a/kernel/trace/simple_ring_buffer.c
+++ b/kernel/trace/simple_ring_buffer.c
@@ -220,7 +220,13 @@ static unsigned long rb_event_size(unsigned long length)
 {
 	struct ring_buffer_event *event;
 
-	return length + RB_EVNT_HDR_SIZE + sizeof(event->array[0]);
+	if (!length)
+		length++;
+
+	if (ring_buffer_event_needs_ext_len(length))
+		length += sizeof(event->array[0]);
+
+	return ALIGN(length + RB_EVNT_HDR_SIZE, RB_ARCH_ALIGNMENT);
 }
 
 static struct ring_buffer_event *
@@ -236,12 +242,15 @@ rb_event_add_ts_extend(struct ring_buffer_event *event, u64 delta)
 static struct ring_buffer_event *
 simple_rb_reserve_next(struct simple_rb_per_cpu *cpu_buffer, unsigned long length, u64 timestamp)
 {
-	unsigned long ts_ext_size = 0, event_size = rb_event_size(length);
 	struct simple_buffer_page *tail = cpu_buffer->tail_page;
+	unsigned long event_size, array_size, ts_ext_size = 0;
 	struct ring_buffer_event *event;
 	u32 write, prev_write;
 	u64 time_delta;
 
+	event_size = rb_event_size(length);
+	array_size = event_size - RB_EVNT_HDR_SIZE;
+
 	time_delta = timestamp - cpu_buffer->write_stamp;
 
 	if (test_time_stamp(time_delta))
@@ -272,9 +281,13 @@ simple_rb_reserve_next(struct simple_rb_per_cpu *cpu_buffer, unsigned long lengt
 		time_delta = 0;
 	}
 
-	event->type_len = 0;
+	if (ring_buffer_event_needs_ext_len(length)) {
+		event->type_len = 0;
+		event->array[0] = array_size;
+	} else {
+		event->type_len = DIV_ROUND_UP(array_size, RB_ALIGNMENT);
+	}
 	event->time_delta = time_delta;
-	event->array[0] = event_size - RB_EVNT_HDR_SIZE;
 
 	return event;
 }
@@ -297,7 +310,7 @@ void *simple_ring_buffer_reserve(struct simple_rb_per_cpu *cpu_buffer, unsigned
 
 	rb_event = simple_rb_reserve_next(cpu_buffer, length, timestamp);
 
-	return &rb_event->array[1];
+	return ring_buffer_event_needs_ext_len(length) ? &rb_event->array[1] : &rb_event->array[0];
 }
 EXPORT_SYMBOL_GPL(simple_ring_buffer_reserve);
 
-- 
2.56.1.915.g69d5ec7298-goog

