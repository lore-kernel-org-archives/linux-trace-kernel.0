Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410263;
	b=0OfBl6KhF3OoW/imx88GMXjqUlnLO9Mxt2JAlmPRJrRJoMhPbbqNVXfnIF9lsjNv3SCL
	 13ZwwQHmSZc4PrldEuLmKT0BKoxWmqwoTQBM/mg4nB3tOm1n7tOmT/nDzdqDVAoIVUCtD
	 JNRe8KKyIGnmNKe9skAryDcSRFLUeiQDmTE4vBIBmDbC0RQnVwb1j6lmb1Wpi5fpI6a5I
	 TSl2B+XJxG4P0LiZSqZQRqPdhxX8wATfOoTmiN+m5VaALhOVxSbfOJgvbbCb09Q9Y5BkT
	 BCcdsHFvNbUOiqMJU1TTTWHqvjpl0ye/6URZBb5LGwlDsH4AnQYL5cIWv2AgPG6/SwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ao7+B4MyxdEzowbTo4+hCIpn7A03WMARYM2Oj5b7mMU=;
	b=OxCn3Idp4J3dkGXy/wped/OuZUwRCSJ1aaFlgu6IUBJ1LzEc+/d35d0cSO3Fnh2q4xDm
	 3cTgEyPv3i1DZGIayDDQ01cA5qmrMxtvY/ab/6XDEPVHihjBxaJBmtNLyiRbI18Uid/1c
	 qYeUCa/EH6LeLm4ssU9n4A/9wUndfo0qv7Bn8RW+BPdrwR9YFNV3nvMh0AEMauBqv5N2O
	 uPOVzrLt8XZLVz7ltplG3ARV82+UM8hMq0z9C/MuChBDHed2AygfzGIy+AYgKVXnCMuL1
	 ccEMhT0SZhTClxj+v4DjxDqmERAzixLOvg2po0pbNn+v4BQ/s/JQ097ZGRVjCUu87xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNWoc9WY;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18FE606A333
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18FE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNWoc9WY
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1379923f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410261; x=1797015061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ao7+B4MyxdEzowbTo4+hCIpn7A03WMARYM2Oj5b7mMU=;
        b=YNWoc9WYNkJZBjSbdWjhFxBIlpQj5SCq5pmv83c1w2LWEOGugoqJT/MZ+X8P2Tue8Y
         /UVczUcMDfJ4xgbwLr2kJRX1ZBGC4DwbOSkwX8nOrFdjderiu9ELXVI2vD1vc5V3mqX8
         PrUkWfCM+/tA1xCbxVXCCVpwS77nHsYOugaVouPYa/KPeWu91BW87x3ipDghQb17AToG
         PgWOGhnYO0Zy8ba2gVlpp+s9B81C7+S6L5OcuO3zZq0mXJEzzUjHDazBeGkTX1lIhhA/
         UwRoqMAMnRhJQLffRBshWrLLyNyMf3aDfSUBiXVm+qgufofKtDBeqVsdh/l9xws7uNqY
         gJug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410261; x=1797015061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ao7+B4MyxdEzowbTo4+hCIpn7A03WMARYM2Oj5b7mMU=;
        b=z6AOwbtBFwXvudfcsWK+J/xvmns/unVZ/rM4hEJN4ZfF0PG7xztu9hZ8U4M3UpLa+G
         firNL/mXg0MKL0dCbD8ngeYpTRoY4KkUsY3CjTkq80A4IAPU3fa7PARolpPLyPsrgnxL
         OOR6WZTFbV3EnY1lG4sbOynse6pSgKyKfN9EjrUIljTY/2r36DLR87c6ryyp5pOL8poV
         /j69sef74l7ZKwtGf9MAsfa/MFW0ysH25djiCgSqhPZGjYkJ7bezlLcDO41TIr82gids
         A9l/OQTWAkkF04vl+seJa2RdNTS0MBubQMqHtrOZMg/Pmu00DFU+KWikF53jxluhwi8c
         p26w==
X-Forwarded-Encrypted: i=1; AL+hErHSsP9FUMHSIV9ac8KVoCdamwNVGMuu4oo2FjVZje0OvhSaBCE+PP/tDZt0AHp7AJoiC4HxzrNZnZLBovoue3B2o3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXR+ha2DWg7NjGQTFC0MA+39AAh1wcBLmN+Z2bqCxJP/5mOOcq
	+D33sx8p2P00eBsFjOFqJMvbwnti7zHUoy8FaXYXS/LqUb/DCpj7HcIs
X-Gm-Gg: AZFdTZeExMJt7CC183Kb+usCV8T2I/8VNkilm2IrAH58BP/XA0BXXATMAhiV0SUkldx
	9kSuzWhif5OlzbdIwNBtDrv0W2mwqgofsDrM7Qv/xmzR6b+y22Uh6JAXpiJENACsgk9oy1TRLg3
	rTHOsthSNDgFZr9abKcrLUhO8AClm+JzExL/T4w6F2bUZQXXf4D1NAcXdc9Sn2wG52uqV3uf2dJ
	5va/uYB4VsfLHBhUs6X9zBEW7hk9fyNBfQlij6JsVbdJ/fJdBD9uL5M1MrlEcrIJIuh6oZ8cwMR
	y5c10JoaGZgDpy1SPrG34kLgLxi9FccmlegmwACsFx5TrQ5985R8VzmbWHDo2eHP4ZM6BE/7plM
	RBixWFtmVMsscievflHCjA9lz2yJYO8ekJ1e4HtOfVzG/lUSCbMhD9OAAHukyc34QwzZr+4MOHK
	gFNt2FcsX8ii4l0ANo9o4ll1M0SrMSmiLlSoMIyCN9HVcj85LMTj+ZmEpzaDqWeBODtApOjK8oT
	Of1Jal8+/YRk1BT+aCDWL11D3oQvZU8JxrLQEYSizgTsP0XbCut+5KNeZFFPbqghtbWHswSt5aq
	7MQqNYIVWa3eRzWrnfv5RXg2beaptDMhT5FajAaeKJ0J+2SUrnm+ziHZGHWDu7AerOWmgXNH5mm
	rRdbdmUX+sMqHvA==
X-Received: by 2002:a05:6000:4616:b0:4bc:bd14:2fb6 with SMTP id ffacd0b85a97d-4d1e9b1f33bmr5490062f8f.21.1796410260859;
        Fri, 04 Dec 2026 10:51:00 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm7109497f8f.59.2026.12.04.10.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:50:59 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Do not cache the event across trace_pipe splice calls
Date: Fri,  4 Dec 2026 18:50:56 +0000
Message-ID: <20261204185056.207092-1-devnexen@gmail.com>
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

tracing_fill_pipe_page() leaves iter->ent set when an event does not
fit, and the next splice prints it without looking it up again. The
reader page it points into can be freed in between, for instance by a
write to buffer_subbuf_size_kb.

Look the event up on every call under the reader locks and clear
iter->ent before dropping them.

Fixes: 3c56819b14b0 ("tracing: splice support for tracing_pipe")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 181b565786a9..a399707b62c7 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -5626,14 +5626,20 @@ static ssize_t tracing_splice_read_pipe(struct file *filp,
 	if (ret <= 0)
 		goto out_err;
 
-	if (!iter->ent && !trace_find_next_entry_inc(iter)) {
+	trace_event_read_lock();
+	trace_access_lock(iter->cpu_file);
+
+	/*
+	 * An event that did not fit in the previous call was not consumed
+	 * so we look it up again in case the buffer changed in the meantime.
+	 */
+	if (!trace_find_next_entry_inc(iter)) {
+		trace_access_unlock(iter->cpu_file);
+		trace_event_read_unlock();
 		ret = -EFAULT;
 		goto out_err;
 	}
 
-	trace_event_read_lock();
-	trace_access_lock(iter->cpu_file);
-
 	/* Fill as many pages as possible. */
 	for (i = 0, rem = len; i < spd.nr_pages_max && rem; i++) {
 		spd.pages[i] = alloc_page(GFP_KERNEL);
@@ -5657,6 +5663,8 @@ static ssize_t tracing_splice_read_pipe(struct file *filp,
 		trace_seq_init(&iter->seq);
 	}
 
+	/* Do not keep a pointer into the ring buffer */
+	iter->ent = NULL;
 	trace_access_unlock(iter->cpu_file);
 	trace_event_read_unlock();
 	mutex_unlock(&iter->mutex);
-- 
2.55.0

