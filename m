Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304162;
	b=FUDgBti+TtTu5i1jCFQ6AX18Ygg+DcSg1cRg+LzMvyXjD4tLhvu4B3iGjPBx34Q/PxM1
	 D1JVzfMMMa+XQCL6bPhv5BBpQ3tIvlN7SdMJN1kJP+yK549WAMT8roaYCX3o7wcb6qxjl
	 irSdOVR3o4icTSZ6TWj9UCtT2Xlw8jfU/CyImgOVUP5EBeVO4NhxM89bMhUw2RJh2ix1c
	 ekWYYCe+FGAYKNVr9Kb5tJl1L7bTVxiDDm2mZAnF6jW57VfZ6K49yKMiXfERlDAQ6hquf
	 qptGwm/kvvPyCaMnvz/a+hz4jFBdK38B+wWtuPDTYlCc7eeBflrEx8LQ5mMOKvHHHoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1h09fDXgNTEoP2drdxlcxr1WV2BQkC5vOcOCBipJNjQ=;
	b=c4j7EIA+/0MIDIGp4ityS0mZ4tBNSWEYRzN6jxu0dhLKp6BA9LT9n6mz7q7EYkhXZ5Ks
	 Qz3e0PLPikkrrgfGLK7OMajx9+e/nYDtBSF9RR+3/2ORo+5i3LsnFq5wrZBLi9LKiX1CA
	 mlJ9vs7f0AcVChGr+ZyvZkGx1yzT8lfJLHEBpXYMkAy8LXa3ggbne8Wa7kRhyVz6hpFQg
	 Dx2pwLh3ruQVdO2f5Nep8bifY9WZ8yZ7ypksaBVpQTNMuT/vgmZ+rTrpDIV34kJdcS/mV
	 0zTBdXY6SwTPOK/qU54inbNgFsXboRA1++EztdI0crvaxYWALALHhOVTWRZDFQRrnqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L555gWYI;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A631F606A320
	for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A631F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L555gWYI
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso2412207f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304160; x=1798908960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1h09fDXgNTEoP2drdxlcxr1WV2BQkC5vOcOCBipJNjQ=;
        b=L555gWYI9Uaw6neYpBfo9GRq6lrEkHK4ex2n5qRsS/DzWM+kvP5uwpkhVp6fCfhWtc
         Aiqa6alBR5pLa8HthHuO5JMJXa0hY2HILAAUQmQt+O7sSvtGqW2MGM1NM4SgVF+WYbvu
         tNtEYwnYfefXmCfXDxLmU27J11laiXhhrrgaWUeu47lXK9CAfeBcdBePziizb9eZipV7
         ncpScBq9OGq+jyKSvTkzbNBvXWMCaQGZV7Bgf/XvGYMZ4PQKPRlCQKpnBu5uC3i5wS+d
         6MiJVBRyLEIY/SGV1lfhWg1WkvPC9aK0X3NUR3hY9+KzlCtX5GheMO64ke6cl1poI7B8
         PtCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304160; x=1798908960;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1h09fDXgNTEoP2drdxlcxr1WV2BQkC5vOcOCBipJNjQ=;
        b=neT7kfemzFFc+oCI5kKj0ua4g7QdtraAb80Y9gGCa8i5MbSP0usMFOif4VNrhhhNO6
         dnHt5VXfnR7DBwfAqTFzcpteIOf7oXHjNyOEq+6ThLqGgGQTYJs6WfqGNdacNlGa9KbA
         u1JXYt7yaOLGvcc3W/HKnql9eEM04d42jy+QZzXIJgpg6RbXaD8F0wzR9sc+WEoOzn7h
         rfOsG2YN3ZyX1NC8ak2Z2PMr97FLTt9JgaJyDmBA9Tp2wQw8G8RD+c9VGlUTkHxsUGXQ
         0knE2UPfd0sjKMxFnayPLGPgYjq0q/X0CSG3UVeKu7JdO5EuipzQvWnup05+VkCTQf4X
         ImpQ==
X-Forwarded-Encrypted: i=1; AL+hErHqNtV4RiCW1aDYUjntQfjrRRNGdkwq9AUHls1mUsVzFD4CytA08ksjdvjbXCkTxom2tGnU07MYrR7GapB+mjCOXZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBHKfdF8CyTV4dEYqc9lrA1Hk84U6eoPdg3HcRk6w+KBmHDyJi
	sdExTtCQ3YqZCMGQT+8g0WpPG27zcs/vcR3tDgpdq488h1AEStss62JFkjiJ/g==
X-Gm-Gg: AZFdTZf96OYzzAVe2yOdWUom60qZ0TjhWP993rzb6Z2iPy1HFV0jIH/SZNCMW6JtG4/
	1eZBP7cRxg3Qz1i+XCSp2ILTQc0cwcyRFuFg3p/bH10+4tDoQVWseRtDT/+R1vGh2U1LLHhDix1
	QCn0TtGFNBbphhzrsBVrgUaklXgn6IeFO4CYL8glMflSLjiaU+hBLS1Ykk6hWfHIiCGYOXC4Fzu
	UHRLhKwfrftuCwXqnWApRBTaSDee3NxJwDOghV77JixXzmiGsyBIzLgun5aFDlbYyh/KEr8CzFw
	ht3cM6JiogZhMhF3nbaQvuvnSwo4xOD2cDCMCtvwl6lovBCXIBz6HJdTs3y5HYD81jRGiFfpEIA
	Kb/OK7oSSAmbGu4NqJ9W6FFguW7cYlDmzAbASC1KGyJ3ZyIqoeuCC5+pB4/Hh/Ouxa/tJeEaZWs
	suZdKZoZSfVyZhXB9YQld5buHUlwYpcgMpxnZSL/KCHm4GmkxYsyVTc6m621enYJsEvGvi+BPmw
	sShXlxbarFvNxa1vGB8y2vWPfpe2/Dv0ev5tVIM/8igk1AeGubwBdITq8JBjES4Uan8nm/6ik80
	Hm9opgf7A4F5/8+785AdW94sXCHf6JAZtY2/yctHzPDyGNaSSNmgKrFM/lMv1B0ouErW2wx29Vs
	gSNzLbnkfUEh4Ji1XdyymAGphW9b20XPbpiQ=
X-Received: by 2002:a05:600c:34d6:b0:4bd:b775:74e8 with SMTP id 5b1f17b1804b1-4bdcf8bec9bmr245187695e9.12.1798304159591;
        Sat, 26 Dec 2026 08:55:59 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm564548005e9.14.2026.12.26.08.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:55:59 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Fix NULL deref in cond_snapshot_update()
Date: Sat, 26 Dec 2026 16:55:56 +0000
Message-ID: <20261226165557.673095-1-devnexen@gmail.com>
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

A plain snapshot trigger passes no context. If the instance also has a hist
snapshot() action, cond_snapshot_update() dereferences it and oopses.

Fixes: a3785b7eca8f ("tracing: Add hist trigger snapshot() action")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_events_hist.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 33d4292b4b6f..4f463c2cbf45 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -3472,7 +3472,7 @@ static bool cond_snapshot_update(struct trace_array *tr, void *cond_data)
 	struct action_data *action;
 	u64 track_val;
 
-	if (!track_data)
+	if (!context || !track_data)
 		return false;
 
 	action = track_data->action_data;
-- 
2.55.0

