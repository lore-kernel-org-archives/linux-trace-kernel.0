Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264708;
	b=HOElqf8TgZlmIrXPl/Qk80MWEiM6P1afjylrFDKlfO/fow51eauAjsJZA/guINfba/FY
	 BGcjIVU2Lao9jB00+DZKU04u94av6HCP90CuB4JjPDlcTgUuyR24pC75bIXyLt33M9Wm9
	 9v/DtHRWzUErBFPRHRSoWidKq+6J/0PLJDyjaxQEY6bJ6SV0CBMlvUxgkNN3hYHpgoD8d
	 lOGEJloDZOulPrJm+hOCalf6KJn46xRMof/1J3M/pVFNS4jglVdR+KGfI0HroNccCBWcZ
	 cwslaIIEBcD6d/hJx5IZE5+9Dc1XA/Bq+Syf1mUvMOeMqV6BUurGrWUuNLd1CNwFZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2jfQo75z/Hdiihl3gwI5Tuvv2ubnUkEZ5djs7Oez+tU=;
	b=JmVulrEJWsKixoekAd3nSmPLJnpO6wRnSulz9/UhoDzVl+nMmT7ePEC5sCbkUgzzUio+
	 81L5RQ/UKTjHDRRJRRmnIOoDiX+wNgFFyW0shZQXNFGUZqJG7mK03sRjKKswwjY/vWVyE
	 l1LnplpMRHiGkfcCUqFasE4LB/DkKg8ZN00d601newPw5cl1bC/DalOR0i0t9q/eNZf2n
	 jY0Gj20kHxyzk7rwdsayOyUMIL+VlOAo1r1pPaXe9OpEB8eQVB4Rt4mooXvTyBVkFi29t
	 I2QKKm/otdGDlc2DNwpkrBT5tKplRlw3WNL1mAPxp3r3ar7qBV6QPmfHYry4fl2pnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGdyVxce;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ED7606A32C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ED7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGdyVxce
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-98301b325c4so1000645241.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264707; x=1797869507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2jfQo75z/Hdiihl3gwI5Tuvv2ubnUkEZ5djs7Oez+tU=;
        b=iGdyVxceL1s0Jk06bVrKG/NWd5lzaUI9iuU0o5Tolx20O9ZNv3g+GeptvdiKNSO798
         03NsI1n2wgaKrjbQjUtyqM/2S4oX+2GZI2+mb2+OST5Jmr7UzFaBYSHz6vDae08h9YIk
         ggF7SPUnd02HRFCOYnY2fOToQoM+DrmPWK4S/dsRH5ScGhoKWOl11pdIhpaZH4GMAbE5
         fR+N0daLRdSLOibioo8TprvAnHhBUDfiqK8YSnNdK3CCxkGV3OhaHhUhvEeuOuhzvVoB
         32x4ZcgFHMCq8W4FMGF2UZ4jsxq6L9j+R8WKSQFTwxmf0WXg4KmMCE6jrb1mOMOq3gqm
         2TKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264707; x=1797869507;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2jfQo75z/Hdiihl3gwI5Tuvv2ubnUkEZ5djs7Oez+tU=;
        b=dMbNP4MtYaW3PVaAfoRAPd4K96zh7cQ74cWQBgs5oY5zkZ3fEvgL7gOfj7TbS7S2Jx
         VMOxMBCOYqTTDN36nIiovNHdDDRuiZxun0iOHiell/eeUPeexUU3SJxn2QFoAlgJ4Pmg
         5fea9N5SnT7Gk/cxwPlj6ZGtSPPh9F6kooeIMq1/0WRmMQXCzRCoDdcFA8kC4xR8tRma
         RwboomrXBjxmfYDtPUedIg9+Xqt4y+l6u6UZzPidb8BNFz2oufh7VhYnTLV/bJzcziUa
         rYZ75UfIADdy5z9Xy0RREkIYT1101yvn3qLtq+l1QTcdxADmbH/hP6EpViSo17Jo8Vb/
         naGg==
X-Forwarded-Encrypted: i=1; AL+hErHDjZUHMKTimXNww5AG1N4sL6LmpkaLIQI4ZZOqLPyifGsuLmIMcEMlFYdbC9sfheg/BZrI4HbSywCW/A6lk5ez70M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGK8fMKU/Vp+MNdVOj3ZMRwGNXNhyz+cBsNH9ifrVm2MQpMBmmR
	VCiqzxl8Qdx+Zsc1fjribOCKhGfbWRi2A3BKyy9+5N9CPjPVKwyO1rl+
X-Gm-Gg: AZFdTZcBOaAKFMzXACVdWyON9NebRWHPb5mrQp+C3u96CPUsqoQsFrkGc1SX44Tv74B
	8KeeXur8jXlg5g6H5OMKmXfJukl7iL+MiZBcvMud8aOwSLCre6o6eeGpRz66DzS03o8hv1BmU6n
	ECoq8em+mzI0LP6PDKu4iPF88GH8l++D9Su0xU+A3IT8zXYWV9uWS5LtuuZNvjMXx2YY6hGcy22
	Yx+BeGOI8cyPQWH4Yoa0h17VpG9k3qZd3uxHSckrgq2eNtiHrvMUL3pf2aCrojLrILMVDn90Pdh
	e8uLLQ4X+qpVF0z/UPZKCAhqe539eC5zB9PLJidgtLE9fAcB9eiDKpHhhjRmrvmmIZeyxI0eSfe
	oEdckyNSpv1orNCjy4NetmHmFAmMK8xSLzGeDN2llkKkq/Ocf0HN/qLmoz9Evq5X0sWOim+exGc
	Epq3uogZZH3P34Ad/iGyY/kAEozDx3rwW/++D2hFHVKPzqAdiW3hOhfCMGe15p7eFE+Zt17fDS2
	NlUNgRJrlHms+iLcd0K0AW4K2NrL/KR6VTn5rYT3XbFtKeQZdSM/Q68i3aAcuMLB4jS8yyx9bUe
	+uKgrzmWHvTd82zOlGRCCQ5R9PUGbGaqT1k=
X-Received: by 2002:a05:6122:4d0b:b0:5f0:35c:60ff with SMTP id 71dfb90a1353d-5f17eacd39cmr3299662e0c.22.1797264706613;
        Mon, 14 Dec 2026 08:11:46 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-92407c60e08sm38464796d6.31.2026.12.14.08.11.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:11:46 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>
Cc: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH] tracing: Compare field offset in compatible_field()
Date: Mon, 14 Dec 2026 10:48:11 -0500
Message-ID: <20261214154811.0b25605f2f163195@gmail.com>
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
Content-Transfer-Encoding: 8bit

Named histogram triggers shared across events whose identically named
fields sit at different record offsets silently record wrong values.
When a second event attaches to an existing named histogram,
hist_register_trigger() reuses named_data->private_data directly, so
the second event's records are read with the first event's
ftrace_event_field descriptors.  compatible_field() checks name, type,
size, and is_signed, but not field->offset, so sharing a named
histogram on pid across sched:sched_waking and sched:sched_stat_runtime
records comm bytes as pid.  Compare field->offset in compatible_field()
so mismatched cross-event named triggers are rejected with -EINVAL.

Fixes: 5463bfda327b ("tracing: Add support for named hist triggers")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested on v7.4-rc7 in arm64 QEMU with the ftracetest trigger suite and
offset checks. Applies before or after Kyuwon Cho's v6 series
<cover.1797148495.git.kyuwon.cho@skku.edu>, which extends these checks
to expression operands.
A minimal reproducer is available privately to maintainers on request.
 kernel/trace/trace_events_hist.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7f5ec9ff1..88d455a32 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6473,6 +6473,8 @@ static bool compatible_field(struct ftrace_event_field *field,
 		return false;
 	if (field->is_signed != test_field->is_signed)
 		return false;
+	if (field->offset != test_field->offset)
+		return false;
 
 	return true;
 }
-- 
2.53.0

