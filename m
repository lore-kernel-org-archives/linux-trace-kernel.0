Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324421;
	b=Ftsc2xjB00Z7n2Fa+dG8NZXMfydkGm/kf/1XT5V7Jz+TZ+YxBZjlzVQZnOzBovdJJ/V3
	 To5/WspOSMmEjKVEM0O+VH9wTftlJQyX1eEnIM0qNZnV0fimuaiU98Z/b74K8bSNz3tv+
	 lS5OuKVJ3XARHheHZZenanvdE6Oz8jShAvdjQ10dGxDraYE+QaRMLOEkVBc6hIcH9HTZO
	 0rkiy0ykYqSLJaXlrOdDVK9rEoDRx2NC1AN6FAuYqW6B4aHCDAs/f+LJynoawpwyR4d6+
	 ola4pi9Lj9+pO/pAngf6u/4M99il1oo3Y3OlhXDLUk0DIBG3VNqRLsr2pNU496DVARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vJSDv58OtcaRWJA0emqCumw2bU6cm/f2IkY3P8QZDbo=;
	b=XBbn6FTChP/GNLsxyK+sRhkiWnbntS5BsRbx5t/HOHv0Ek53uxqGT4iXvCIWZ+V86rJL
	 OjoN9uEVIbK9KoQi14GiIciCR2AqoX6yrBEDUanlxHkfcEQJ3WZrbDKrpBv1VK61QkVlf
	 e4O6SdaIq9hmCVZn7FvfE5kkhStz7xzfdkJnrBUcdIbEwaFNmT1qbvRnonJhgsKXatsS/
	 veAc55pXvD41kQYKq8We/q83kCQk8KqtpofLRUPw2xFxaMan/bPhKC0nU9JNRKZvoC4RI
	 GzqmdiFXKoHVVriQcT6SRsD02ubpd6/dBcEw9WsFNpbEoHLUbT031UGSHj7knS2lSxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J2yO8zdl;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F5E606A689
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F5E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J2yO8zdl
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so142327f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324419; x=1796929219; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJSDv58OtcaRWJA0emqCumw2bU6cm/f2IkY3P8QZDbo=;
        b=J2yO8zdlm9wzsN9mPCCei3rKq/q8WjTYFbo2iPimKBI8IbX7RAG0+yOOKYmhJl3Z37
         Ls1PfHXyNhadOiOfD/0U787L5QHKdjpaHETxOF4WBy+kzl+KvqEUlbEey4E9Wo6v9SR2
         5baK+rFt3yqt0jgKt7f8NtU6XhHGs54AW85oiEACa5jaqE90oSlf0cVnjD/D7J75Fyhq
         F18v3gWX7b+TbBUBmQOY6TT2QnZoYxfj65N7X+SrF+e/whbUYsqKMJWYlln5Ub2o6qUV
         cown5z7XDiM0Xha/VvLNeAf1uRgXMDsAO2EXdhNWnPMN71iCjAU9MvRpI0glyHDDxf2V
         dbAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324419; x=1796929219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJSDv58OtcaRWJA0emqCumw2bU6cm/f2IkY3P8QZDbo=;
        b=NR6Ebgo0YFVeLu1WKO9vIL+mFUZTjwKYrnpOrhxjp8OBTY+OkeP4DxaB9NvrGMAxgB
         NUA/scTPMOQcoOepFqiDl70mGP72TnVvsvULqg/LnvfPYeOA5ONnhntq2ULQqPY5HyDo
         RJguhZwPbiLS9HXZqnfI5jjSmDJ/M6NmjSqerFk6CcoXeQiCIcK6MWVg8cqodYW8T2jg
         XJmbGM4d93SVSnAqEejMRorsVGiQBsqktebETIPVoVMLH7SUPGJ5YjOzUTCyIGwV+0g8
         gfkHupHvQLWaHmBE4RwTdGDkBRWxpXg4oiEDJB3pNjsqrpBpvVnbr5qiYJUZgVxZ806S
         in+w==
X-Forwarded-Encrypted: i=1; AL+hErH+mdvqVATQrj5YmaeIsf2+wpiK8+7NSyhYjKFJlBOlKFxO9CQTwztd9iRgTQ/SGH5MVo9kr/oEnxLc85xJh4xoARA=@vger.kernel.org
X-Gm-Message-State: APuU4Z898O4ESyMiSZP5Y5+xwX235NdWVdEtQFtSz6S+u9qvnYdUFOuA
	irgoYwsfRnBeRyEepNO69YZvNjibEto7k7Wb5ZTZc/CcWtHYQbl2ygabT06WNV21lWd4m5xMqTL
	05hUuOKPAtXteHYCCw055pw==
X-Received: from wmpd38.prod.google.com ([2002:a05:600c:4c26:b0:4a1:e780:89af])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c092:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bba5e187bamr487496555e9.15.1796324418486;
 Thu, 03 Dec 2026 11:00:18 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:51 +0000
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
Message-ID: <20261203190007.2431041-4-vdonnefort@google.com>
Subject: [PATCH v10 03/19] tracing/remotes: Use kstrtobool for boolean tracefs files
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Use kstrtobool in trace_remote.c where possible. This is more user-friendly
as it allows a better variety of input strings.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/trace_remote.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
index 8a1a0c4ea626..bd1b26cd981a 100644
--- a/kernel/trace/trace_remote.c
+++ b/kernel/trace/trace_remote.c
@@ -235,10 +235,10 @@ tracing_on_write(struct file *filp, const char __user *ubuf, size_t cnt, loff_t
 {
 	struct seq_file *seq = filp->private_data;
 	struct trace_remote *remote = seq->private;
-	unsigned long val;
+	bool val;
 	int ret;
 
-	ret = kstrtoul_from_user(ubuf, cnt, 10, &val);
+	ret = kstrtobool_from_user(ubuf, cnt, &val);
 	if (ret)
 		return ret;
 
@@ -1151,10 +1151,10 @@ static ssize_t remote_event_enable_write(struct file *filp, const char __user *u
 	struct seq_file *seq = filp->private_data;
 	struct remote_event *evt = seq->private;
 	struct trace_remote *remote = evt->remote;
-	u8 enable;
+	bool enable;
 	int ret;
 
-	ret = kstrtou8_from_user(ubuf, count, 10, &enable);
+	ret = kstrtobool_from_user(ubuf, count, &enable);
 	if (ret)
 		return ret;
 
@@ -1235,10 +1235,10 @@ static ssize_t remote_events_dir_enable_write(struct file *filp, const char __us
 					      size_t count, loff_t *ppos)
 {
 	struct trace_remote *remote = file_inode(filp)->i_private;
+	bool enable;
 	int i, ret;
-	u8 enable;
 
-	ret = kstrtou8_from_user(ubuf, count, 10, &enable);
+	ret = kstrtobool_from_user(ubuf, count, &enable);
 	if (ret)
 		return ret;
 
-- 
2.56.1.915.g69d5ec7298-goog

