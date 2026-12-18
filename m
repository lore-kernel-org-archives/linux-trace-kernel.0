Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628626;
	b=P9xFsyKhoGZDGtveEEyxc6yLzB+1DthGkhRs0HbJFYvmoBGyaI3UpBV+Oy+MJ1r9dzCD
	 oQv4Tpt8gDot6SCaGBgHiCwxbqlbEUMvHcVzAhrheMP/p+BRiPC6f3ZftfotsIpUaiIDh
	 /40T9kb0nz87ED20S9d2OQsL8em/63DZlPYxny+hIQuJCO78yvp0ENaIBLSeKKXhTmLO7
	 DyaghJlnRauWZitFZ2MNnCUEN4oGn+8mUu2V3dJCbq+jlrhJouf8C6sG0fShweokShgCg
	 8Hbavn4WiqN2fJVPFHRP3jbKeoiYul30A1XYiXIyqTXtz9n0jxj7dOnH5S2w/Fl2lJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Up0B2de5AR6Qt4O+kS+KxGoT56OLc+lqbe0Z+LYxOG0=;
	b=FZC1kkJ27mYUbslalMhF7+n8sMbktjQ/ft58RUbEjG7rF4f8tS01Q0FVIq0zbUR1W728
	 jyFg4YGxPyY6RQjbhIRe7OputM1ONXItql8PgvVXILGWvbzBVPYaTM0o/KN+7zFwWXJjo
	 Mi03UZJvhPsVkbCDbTPeSJjcWOAjroKrqcxSud0vLWKsyUuNG6+3BwIFMlg6TpUDtC/TU
	 9BxIMZ6VgXkZaBYQkB0/E1rV6ycrFRtUbZYx9b2BjUXTkz+ss8pr7mo/WQ2EQc/RvOCT2
	 3EdJVsGtStU2kCtDvteTC0Y2cFA+Tn1nk9OTr6jZ+lMHUw/wK3Ds8v4KcDfDDNqltSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSCY+41F;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A70C606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A70C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSCY+41F
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4e8cea62795so553936f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628625; x=1798233425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Up0B2de5AR6Qt4O+kS+KxGoT56OLc+lqbe0Z+LYxOG0=;
        b=RSCY+41F4iBM9JFYe7ng4omEoJy6wGzCb73HvL+uufpwbFCxURNHC9HPbC1D9u/gZ4
         Q6ZTrBExeDQIg/7moHTiaAozhI7JH7wU08uVmpfLGVnzvugr3FXloGSFNMvYQg+cmzOT
         wkCHRu1z4CcEIR1FBOJVXdKSFKjhpuls0DWbG+adsIhvaDPI29G9GKQ7bGmYT2mf7XUY
         z6sg2q6rQB6D0UR4yA0LvxDgy62xhrj0m5/3MAStJRnk0fB3yOx1J0/mDrk/5Z8vHjQl
         J4q+91imZwM6xGyZ5si9v5Ld35tb6TD/SS9mj0xd1KE3zEQhTs8uRP0kRAJnFYkP3l1r
         9jlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628625; x=1798233425;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Up0B2de5AR6Qt4O+kS+KxGoT56OLc+lqbe0Z+LYxOG0=;
        b=RigyP13tWWQPOZXF9YjDikpKJw4W4Lc0dNKau0PFq6vgX1+OE3Xd9iR/Kum1aYyrNW
         ole7ZNBTr/zg2giHJtCIdw5aP15kizhm+zy8Le4NgJxCgsbOMimCZ+zarqf1gF4KtAlE
         p7adJlEtcNXt6AxgC5jn0orzH4dxYqExArE4gGdZ1dVmVkA0YNwChIAFSWATwiFzwhPX
         7xeRiyYAKEVNOOaMmoxWUZxn6nc3y2AFXQjsRdCqBPxPcYoo2JMQQdETiRh0WsgVcz5Q
         3uZxaMp7+Da9kJ75uiFkOh2Wy5L/Aa3KUlJSETYPtCsMgM1eCkXBRBkrsjqwr9eHmfFW
         c/Ew==
X-Forwarded-Encrypted: i=1; AL+hErHOLN1RR535KM3CCjWyEzxxWjCGTl5WoW3F7Lzlr8IpJJUEIceXf215HgvLeruF+mXZciuFGjzjdwxLFzBrXJEgkKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG92taw7jiJSlDEoIjsXHzlutzACLbWGEZVHb5RIi6ltrbMUa0h
	l9LoP9blHRtQ6VAkZvW0FpWKW9fuI2hnERN4F43U3fZhlpNhZXGtXAKW
X-Gm-Gg: AZFdTZdUOFr43vTHG3HaoS/YJy/WSyxoO2rG05pGNc7ZRyHRrp1dE85Xlco2nu3sm8W
	XC5GsQOC3HzS5W7Rwnzm77E5+QO7b4E2ijPxIx+khA3Yo1qFHXdyzN+t+wTFdhW20KXEDsQv2p3
	JVjH60tIdzdEylSE2S6q+IqDIjXxxoeFPExrcPYdMyYJtFTtxLMrlTmQ34vXd6ZrAzmIlFPhRpa
	OO9PqyNPiki+lknDwWoL3QkkrwFuRsznMM5e4V/PKTwVjUdyWG1VXr+dlQwdKP769ey74T6Xrk1
	o9TuHYtS4XVM057DyCmD+GuMQndGLzmGNbkatOQE+zTELSoy8yVV/R9dJuK5BEnPJGuBg+TDzaV
	Cc5fi9RbRCzg4cHxyADaZ9x2MGRs4iXuyE14Rmnvrml4GYiFvRqA9VYw8PcepQe8NSF40HIAd6c
	+9kYyLUk5oH44f3nBMVXZX3Des4tgEBJmF1h9zzXun/gHgf3ojQFYxSrC3KbjoeGByrZ4U/jd+P
	zL9XTdZ6dtPSzARxQrxjQS3ecRwEdgBIFJWb6MLzqi2E7HaZ7cfOfIegwGkU3DBMq9e150xw+wi
	5rAf1UuddCKFafQSQOkLYr7ZMfCYtisw3DqN+1Xwr3ExA5T2R5U97MFrw2i9L5C1r1Rr3cv8vdU
	EsF50i9/CbIruBi89qISC+PVFA/AnOA9s7nM=
X-Received: by 2002:a05:6000:2410:b0:4ec:e9fe:712f with SMTP id ffacd0b85a97d-4ee50cdcfccmr1995255f8f.11.1797628624651;
        Fri, 18 Dec 2026 13:17:04 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm20742401f8f.20.2026.12.18.13.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:17:04 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] tracing: kdb: Do not truncate trace_flags in ftrace_dump_buf()
Date: Fri, 18 Dec 2026 21:17:01 +0000
Message-ID: <20261218211701.130275-1-devnexen@gmail.com>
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

ftrace_dump_buf() saves tr->trace_flags in an unsigned int and writes
it back after the dump, clearing every option above bit 31 now that
trace_flags is 64 bits wide.

Make the local a u64.

Fixes: bbec8e28cac5 ("tracing: Allow tracer to add more than 32 options")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: David Carlier <devnexen@gmail.com>
---

Notes:
    v2: only change the type of old_userobj, keep the save and restore as
        they were (Steven).
    v1: https://lore.kernel.org/linux-trace-kernel/20261218054058.11514-1-devnexen@gmail.com/

 kernel/trace/trace_kdb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
index b30795f34079..0a872da9bbbf 100644
--- a/kernel/trace/trace_kdb.c
+++ b/kernel/trace/trace_kdb.c
@@ -23,7 +23,7 @@ static struct ring_buffer_iter *buffer_iter[CONFIG_NR_CPUS];
 static void ftrace_dump_buf(int skip_entries, long cpu_file)
 {
 	struct trace_array *tr;
-	unsigned int old_userobj;
+	u64 old_userobj;
 	int cnt = 0, cpu;
 
 	tr = iter.tr;
-- 
2.55.0

