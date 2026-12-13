Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133077;
	b=MfaSlKNm3xqLuyPzg5rcngzoij4TVDYOq0+b228uxbC4sW4N5twOQ1dsjbrjlC2lFigY
	 +Dm2Yj2DTJPPOnZoUU1WNZ3GEiZz0G7ZlKaOJdvt14bFv2KHOt4w9ZyYfSh1Q+uxu3T7i
	 55CEHrAe/ob5rQ1CYTHVDDRKzmKfm40m7g/V5ruy3zXBittPqVz4GFPqq/AziJcgwbn+G
	 qIp0z1zRAR2KS9HBuSdk/nMrYxRhGvXJTlFXan/jrzOOIlzTQbiX02lJW+Le9Tllea89p
	 u7Ik8gg49iEURrWqiW/UdZQQGM14EMmj6Mh4oJfTMSDIaiFFfMJR/drRofatqEy3Nsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rn0BJHmm6INE2rcw7KG8hd7V4gz10HP1A/q/2QmpPfg=;
	b=ylJLASeJdsayXciooz07pFhvDmP4b5Oq+SRBrsE4Twp63yibHMQgx81loyha51fRkfvr
	 kO+5nHHxlsDJKbxGlXG43OOZCSX/v8HoKc5U7lEwab2Iz3EsPf96jILWq5Vo6Vhyk9M0b
	 TlKJNI110nCXZ1nOvD7inf91zcfhXcF2f5dH7H8LiRkmUiFE8366ezPdBVQBIHtIthBK9
	 UWd0Yra9tExH5M0Ey5MnsOiEbyUfckIkLLgZS7/MW/sgvWD2vqAmqvDgJPA/RB2z1T2EF
	 FXVfknfixpFlMkZiHQ/Kd1ztZSgNZXtAiy8jUwBorZSZahJXWGZoOcPp0iEQJjXQqGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtQynIQo;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF9F606A31D
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtQynIQo
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1398811f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797133075; x=1797737875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rn0BJHmm6INE2rcw7KG8hd7V4gz10HP1A/q/2QmpPfg=;
        b=JtQynIQopC4vJ91bOD7xTY1W42ZJTlC90QDQNk0EnqpnoWTouNJLe3aNFKhnCMg747
         ETbY8UyY18U0yHSr3qD8qKcnLPLPJFKwUdgfsUhj1WWWqruDNV70XSfCCk3B0FbkD6OZ
         CRVOnWaBIYz4xMe5wH2YnDY1JqrKVv56Foz+9mKNGPFU4ebsH9lDjk2z8ip1ksgD22yI
         MbRaJ1xpc+bttVgsI44pEfFCMDjc4o7Mcgka8NNaa4Gt1vAsRo0ql/ovzOpDwSLcvSSr
         lh3VTzBZUfPi5IxZCKvbf507hz3edS0JuIfK8u8gZlNyWl8M8JZUEi096aXGUg4bvLFl
         Cb0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797133075; x=1797737875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rn0BJHmm6INE2rcw7KG8hd7V4gz10HP1A/q/2QmpPfg=;
        b=lnW47xc1hI5E/do8CwYyRNGMV60XcFJS4pwQ8bsg4dJ0g25iedfeKZb2nMCcdYA4Hq
         ymQJvwI1sWte0DYSSYjbWB3XF2WuXRi7Da+O0eg2+aocQSXdqZjBcZluz9ZKNytJJt1c
         5ZD2hjIidB6OlJmBYNThCHuVGTGwHmwN6kxdwcrdsXdwf4rpfOkKSWIIWOwt0VBL9EM5
         tzcwKnazTfG9gJ9J9/1tgJDdDAzRkBdAFbiBhnd1hCs9ICvAer+1vtN2eK3tpjrfRYTX
         WkmVzWoe4B/ObSejV288Kv0v1ioUIP0lcjTu6JLMWIQlkHlBVk5HKpA8gdN+QtvjdC63
         VAMQ==
X-Forwarded-Encrypted: i=1; AL+hErHAy1xTbN6X+Y5yrZ4o3Db4T2zdmn9OlMMSfl0/tuY6xOrtcmL4W9QR6jlfudZYEU6asbo+LjHeJSgOoHAK0kv0n+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE99xgh0CtQicblpv80FdHb4jZ6zdtGg1JHfg9fa2MxLPcFZKSX
	EZ34xxJLFfPAuDgwavxjlSbt4oh1+3cOR0OxlMN+UkW6wCURWjzUYWqD
X-Gm-Gg: AZFdTZdq2sgREK0nbwIQOp4L8HyKDHp9p7ixekt4B+Eaba1+l4YrukV4xusNocdioyF
	BnW3BOXG5jyWUlOlmhkrAF/7mxl3ZgK8mJcyUSDcWjJmOLGa++BjB9k3awP94MR0TTQygZZvtns
	Dxs6RDjj5xci/RFf2hvvQ90nqTyiQNn51JF0/J13asJdpBrUaZwdtewheImVsNvnJK2kz1t4yUQ
	Tzc5Ash87vc14+dIdWZWNhhdNCvQsoQJheBwDgbYcB3T0VmpuzQZjybYzPYBLHglH6WhaOgEokZ
	H6Ab3brGZS4WAMRZRHBBLyHz3NsPdeGOsUHOgb0XxCbyLJ7+FyNKiDV8mJRyxYAvn2DBcWUF3Cy
	aqZ2EY1n2XFxkimOn/Kb2b+sQTH76fKGmAY06HABvbAUT0lurKYRoP2oAncVnqtobyAbUCavNC2
	pvccFXh1oRRNgssevZb27fEJa/p0EdI8uERrQzJ5T/NXmQnNuPnyVrMNoOEoNBPbWglM2FEBDQV
	Co/WkK2JQm85DNF4taY+15yN10xrAsHmxSS8kLAZoifSoJURDbeU7MkP9ZNTl+S1UPzOrTcysZg
	CAkAKXsuCB4AnvOjRZJKXvlwS1nkU7ymwo52Ka9DITPcoUwAiTIIlsrIgxLPYDtVgxX+RBsy7VA
	khDjLcunzRRX0SQ==
X-Received: by 2002:a05:6000:1acb:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4e55ad99808mr3758510f8f.21.1797133074814;
        Sat, 12 Dec 2026 19:37:54 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15279csm1133816f8f.7.2026.12.12.19.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:37:54 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing/syscalls: Fix the user string argument of kexec_file_load
Date: Sun, 13 Dec 2026 03:37:25 +0000
Message-ID: <20261213033725.29486-1-devnexen@gmail.com>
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

The cmdline pointer of kexec_file_load() is argument 3 and its length is
argument 2, but the event was set up to read argument 4 (flags) as the
pointer with argument 3 as the size. The read always faults, so the
command line is never recorded.

Fixes: 011ea0501daa ("tracing: Display some syscall arrays as strings")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_syscalls.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
index d9190fdc030d..94ac05c8929f 100644
--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1087,10 +1087,10 @@ static void check_faultable_syscall(struct trace_event_call *call, int nr)
 		sys_data->user_arg_is_str = 1;
 		break;
 #ifdef __NR_kexec_file_load
-	/* user arg 4 with size arg at 3 as string */
+	/* user arg 3 with size arg at 2 as string */
 	case __NR_kexec_file_load:
-		sys_data->user_mask = BIT(4);
-		sys_data->user_arg_size = 3;
+		sys_data->user_mask = BIT(3);
+		sys_data->user_arg_size = 2;
 		sys_data->user_arg_is_str = 1;
 		break;
 #endif
-- 
2.55.0

