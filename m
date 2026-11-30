Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052221;
	b=sgcXB1ijObEPVmlzJi/S1hkHwv8BlpnmNCBKR6yNiwBKyLqlyW3FysDRfkU/iMiIO7an
	 UTGJQxAre58yPVihyLZo+MRluI8IpMnqMG/q7aCqctr96xpgPk3x0iIKVAkrXbW3gfJFH
	 neHtjGrdnPSo8sYqXOhLVyc/GLJ+lojPPlcK5/VbUmw5Woy5vy4/2CXWRoPyP+5ELU2Bz
	 QErkCf2WpECvIJ+bfo7/J168EOriN+iamTgQfCCpFXG9kRyNVFWdiPjQrRNRyDJO7YftB
	 s+X+RwcmahkguYQfFPCQnKMq9FBZY3qbBb28hT75J1apbs/ihjf7v1zD2NqpDO2Epxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NIEqgvJ/EyAXdaGsdr3UMk3G16cccVDsnaAW7Nn9N3k=;
	b=mDNAH75pBAvN/QhI30XmSqnUa9neUd+b+mYjHjGZbsY/rhoOQtfWObFQd2Tx6c9YWqOt
	 6osLGQQsU2hNH1AQwwiLjiv9SB8eFzXNQkrdpaYihbZlwWQss7dTI8z44t8TDDl7nefDQ
	 Qv23fEKCdRGKaXM0YBAGnhqpvh9awE2z5SlifCuYU7ZsLOYn2SJEiChoOAm9XL/6F0Uev
	 6VBdLfaXjnDxJgXHmxS4qPnbqGgttOt7Kg/7HYrNcl9zDb9zJjc2DIHssh/yzfrXKZFvW
	 4fsh/XaUoMTNAeY8rVbnKxa/2zqRMU+TLmJ+pNsiyw7Olg8J8qKUwkjSmPZO3yhbkEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qK0Pp56h;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56B4606A320
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56B4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qK0Pp56h
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so72451675e9.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796052219; x=1796657019; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NIEqgvJ/EyAXdaGsdr3UMk3G16cccVDsnaAW7Nn9N3k=;
        b=qK0Pp56hFDw75IMUzatVvQgeo36QPjutgX/pgnTvcRHMmt47LDw089ANWNyDt9KBLx
         dE3weWwztYIS00PY+tisoPZfBkRuJErSkCKlk8kRvHYKFLBYYfD3AjpMwNOHfNblrVfI
         RhLoU6IMmCzCNSPiXg5vC33MKPdoOHBPelEbjGnd/imxFyMPdOHBMdyMxxc4NGK48tJ0
         GLyQNtSDd8iW0hedwsMqHBmmUt0FBZzP7mAE2QlnLOPebdK7l+MWeX7SbgoDaZgnbYOv
         ONLQTdWQmQgR4CJxMyva2KQmwDl4zbKc7/P71O971Yq1245xlCXqijkmRh3hAYrkIYCp
         H5Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052219; x=1796657019;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NIEqgvJ/EyAXdaGsdr3UMk3G16cccVDsnaAW7Nn9N3k=;
        b=NiHFhdL5Y2e00JWe/BzOBk4nL3bLxscw3JmeTAmVtgbWIWBPyTEXf2sV93LqMksjzM
         O5FL8MW2X15x2Dp651Hf1M4ZurXGP+aE1YdfrmVag23iA0U/dKFFlL+k6coamLIBhIeX
         BndPF5M6bCg68Q730V8OlhIMz5804/Ax01Iird1nOPTaQtG6zl/KSbyC2gMzwj83/amQ
         W/ykcr4wrgnRl22C5ceFnBu9IA/UTR4JD/UbtPMHJYFRV9QLiSY/A+VVGOB7OJuUe997
         f4sGIWT+sTKBP/zxj1ElIZuqx9eWdc27y1Zv0LRHv64T3/tlocvBWJ6eb42ZxwfSg2Qq
         p3uw==
X-Forwarded-Encrypted: i=1; AL+hErGNy83o+2aUFg3YZHSU6aQ8Iao8XEMliXsNPQtfLMhpYvYUTQfohK6CP5YpahuBBWvWBlpvjHrdnY+F86wzKUG8RPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uEh0vdKbKu2xVhttO1AXiEOt2y/8RIcpM5HcuFpCz/kYOQ1KM
	6k+AO/UaXAtxbLHJlw2WicxePSRPIAhmlW3bGdO2+nhGOBHHDlD4TWl6c6yE3kCyrTCM40QCBFH
	dm7NaOrWZdL5EIr5znQvN+Q==
X-Received: from wmbel13.prod.google.com ([2002:a05:600c:3e0d:b0:4a1:93c0:d3c4])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:154c:b0:4a2:729:f7ce with SMTP id 5b1f17b1804b1-4bb8881c378mr685713525e9.8.1796052218849;
 Mon, 30 Nov 2026 07:23:38 -0800 (PST)
Date: Mon, 30 Nov 2026 15:23:33 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130152335.2304881-1-vdonnefort@google.com>
Subject: [PATCH v1 0/2] ring-buffer: Fix reader_lock deadlocks
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Fix two cpu_buffer->reader_lock deadlock scenarios found while working on
the trace_remote panic support.

Vincent Donnefort (2):
  ring-buffer: Use irqsave for the reader lock in
    ring_buffer_poll_remote
  ring-buffer: Avoid reader_lock deadlock during panic

 kernel/trace/ring_buffer.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.839.g22a8290db9-goog

