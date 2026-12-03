Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324421;
	b=HLyOnAdiMS2uEBqAkoyNDpbOGGGPWaeEWVG/BOw4/Ah1jWx+e1C2qpT8tgzK/ocz8pjU
	 3uv9CLaTMYyC/hi7F2v3XkX+nD7bmhOlBTrgyccU9FO7p0Eci/ezj7to+TvT8wn4UIpyj
	 gymLlbdhc10+1isPQrJVmEGWIS2N2gkD1NABaMB91zPB70UFnCn3jSDOsCiy1YdbqYndI
	 n64yXxn3bn6DSzoA0gULIc2wZb7oZUdHrb3dDdYiZMebirCV4u0aagy/HysI5ITAv+SI5
	 +odrHLU4dF5VvRKYlDSIfWV4RBGAKesWq3+11UGFJFNMQYwlTFMmFRzQGJsLgoSmcGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5ZyDFT12IQXZV1DO6RYxjj0v6RZU7VEKxQGOSy/g0o4=;
	b=iiDHvZQn9AIz+8/dE3GCl91yPrg1hJMljHDENd3AWcLb7AbG+qPWQxlIjS0WYjCe9YWn
	 OX/NVXbKiEe/mEufhASBXAleNqLRuOgEhCRQqXxvx8yoU9GMXMO0wmtITOLhsh66zZc6M
	 J/7GvT8YcqcKy6dKd/QNHZ/1577GFz3y7eiWBzbGmUwILy6uH2x5Oqz4/IQCEQt93YJJv
	 D2GwV4qEi1Bc6Z08oL5jUh6oeyFbQjCNyuUVio9J01xuGfo20Y0wcBU8wkaE0NwToOHCr
	 aiR5fDt+CD2kqj+2wcrBNSGliW5tIdBqfv9LBovXgCqBr4y/rDMPQJaMdZ4H66nWhkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tmhrg0Vb;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EE5606A68C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EE5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tmhrg0Vb
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-49953abe51fso707515e9.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324419; x=1796929219; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZyDFT12IQXZV1DO6RYxjj0v6RZU7VEKxQGOSy/g0o4=;
        b=Tmhrg0Vba2pQhepuOXqcS7wnZDTQBJdSEQxW93Rq/+mqkuBMt1j2Tgxsz9u2Tx4a3J
         nNHDkipRUYhQvmVwNoiR5ha+KPwz35s434LBccE+v/Rk2eag9Bis0FZZ8S3t6V3NX9t3
         a5YGs8/gT47aOaDFRYd0duN+rx+DL+V8HfxlFEGdsb44mpX60aAP1t4sOV5nnb2JLjIU
         vB1/ElbDF916K3c1QvQ3D92z9JXya5oVudJ/psgweOnKbtQbVqW+Cm8I2GRqCF3tp4eQ
         qsAqexJFYPus9DjbVMrst8b0FL1NaZOGGLYtSJN+GwhfmYc74p6P4edQfFCGWkpMEpln
         u55A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324419; x=1796929219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ZyDFT12IQXZV1DO6RYxjj0v6RZU7VEKxQGOSy/g0o4=;
        b=q+txiefDe3UJSzIs8JAJGRIfUGujn6cMnR8/aBG/z5R6H68KNkowdcKMVIe1tt+/8L
         kN0TQmfS0dF/NUiTA0CRlnaWyaGqc3CcJJSiD8peJY0OOwzsm0Ds2+9mj6I3LiLcv+wQ
         8GXS5P1SnU/WPcAYFMcG+syMs3/o3bldbrLh7mYVfE5PN+iXtD5D0HsCRcwM3ZdyarWJ
         U/Gd90ML0N9NQK7NVaJVyM0i68Yygv7UIaYD+qLcxOk9ccoGOLPHmgm+bLC6d48KI1R2
         YUoXPIg5+q4FgCoh5ejbui25GQpbAbeVddAjybjBtt89LUZfPYPDthedhfwyrBKcaTnz
         uvPg==
X-Forwarded-Encrypted: i=1; AL+hErEBVeR6DMJoKIRfQWBWfXh4z7ww9xLGc4VrL/0sdG6iHqbaIGblzLk29AJobn8tvF0iCbfQa8D+MxLJF5pofte5Mg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TMAb1yZ+IPv3R97+GjpgAypf6/lueQZLXeh3Gpd+Ed5CY4yDX
	0sMjJCMdOjb46DSmhLGJFACQ468+fnBjRWnDp2Q7cuxvgXzLB2vgT3jWdpOXVGiAb+rOTUdKzZI
	iv/ODaHlmbV1rMNmpOEO45g==
X-Received: from wmpo40.prod.google.com ([2002:a05:600c:33a8:b0:4bb:5dac:6e16])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbc5073e19mr233607645e9.30.1796324419402;
 Thu, 03 Dec 2026 11:00:19 -0800 (PST)
Date: Thu,  3 Dec 2026 18:59:52 +0000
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
Message-ID: <20261203190007.2431041-5-vdonnefort@google.com>
Subject: [PATCH v10 04/19] tracing/remotes: Initialise pos in trace_start()
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

When *pos is 0, trace_start() passes a dummy local variable i to
trace_next() to fetch the first entry without modifying *pos. In that
branch, i was left uninitialized.

While i is discarded and causes no functional issues, initialise i and
keep static analysers happy.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/trace_remote.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
index bd1b26cd981a..6e514e78392f 100644
--- a/kernel/trace/trace_remote.c
+++ b/kernel/trace/trace_remote.c
@@ -748,12 +748,12 @@ static void *trace_start(struct seq_file *m, loff_t *pos)
 
 	trace_remote_iter_read_start(iter);
 
+	i = iter->pos;
 	if (!*pos) {
 		iter->pos = -1;
 		return trace_next(m, NULL, &i);
 	}
 
-	i = iter->pos;
 	while (i < *pos) {
 		iter = trace_next(m, NULL, &i);
 		if (!iter)
-- 
2.56.1.915.g69d5ec7298-goog

