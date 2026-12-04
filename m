Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402205;
	b=3zZLM2RmF5jfnhkV6ugVdC07DCDcCDa9UrcOBam+uJ8U8RTZGEf+0l5t3PE5mxICX1pv
	 piJh9VwxufdwtyY0VnK/7AcPbivGbrKPZmbb1IG7NrVKXSCeJxmbOQVRAHMYKebAlkI3q
	 pk+0JipOkYQJMS0yC5nKpjSIig98Mui/dOSw/gqvq/mGn8KhPg2M7C45GTanSuR00Ce18
	 q4Vy2166xOnaqF9u5/JZ6u5IMDMWHN1ZN/YGQzqyci105rj7cbo5NOuaz+XbL6tzKmA8T
	 mpsO19uPXtDQbLX+9d05O+GCTuDkM77h8Bp10JD2JnS+XEymcaUiTSfBccZYRCoxwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PcdVProE6HoNxl6UvblAFi9AKM+hQjTJsk4vMa52zxE=;
	b=SoyeSXUn1uQTaotN7VALGu8K+Q8XpQJLs7DNDFxRjrwCbjpnxk70VdTiTEmM3OSx662r
	 jl3BIsv/7o6TI9VSsM2KXk/c8pevf0Q6/rksrFSpf/EQDeTLzUtKFn57op/LiQ6KL5xAM
	 WLI7uqZste0FhPlnXnHknmmLL+kDWo7l0tnrjRc9T4UwJLbpiw+ca3Mkv/6LbBfWUsii6
	 qGVkhPX3ZUYYParVnJOdRMzdCFByXb0Z8VmYqxBkMTOpRZqD95KcnUOXJAt6HnmRzmSKZ
	 0EwL6iO6/2FRD4RwkWCa7thdQA1fTC/gKI7lSm1WBvdRZSjqAcSivz6TWqPoyAvkTRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAyCdeeu;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A7F606A33B
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A7F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAyCdeeu
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce103a1cf0eso858122a12.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402204; x=1797007004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PcdVProE6HoNxl6UvblAFi9AKM+hQjTJsk4vMa52zxE=;
        b=NAyCdeeun839mdT4mnvcHfDG/JBHwz8/7MtEW/GsuyYt8ClMEjPjfZ6VN9ePn7qL/x
         G5ImYUkhVvVlvkwd56Wp0kf0NmnK2R65wpUkqSbzAZxfnvmdlygYZQq6595CQgI7tyUa
         CdxMxuRZ8fWsZjVIrlhIUgh+vUEQDGmJu/awXzzUM7ZZUj4g5fOXn4it7zGHoXDV4iyN
         twMAqSnA6I6j2wZVeCzI0qauVTN/khHfI8blBOklr/Dlz+L4ePZ6OWDp6BLhifcewKmX
         c1/HK+4bmVddgI3NdleS2GC1MbOZalwL65TougmhRunz3YLoyvL0q13m3CtjsvpphUm5
         9YNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402204; x=1797007004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PcdVProE6HoNxl6UvblAFi9AKM+hQjTJsk4vMa52zxE=;
        b=f2uK+8jPN02haQ4Q6LdmOXvSVdZgCcHVTGZS0H+GRBUjiRg/rtEbl9Kh2rIWLBeoJi
         pT5lwJn/GzoCJNkbeNUDh2yv8De3YqHGHbhEu5EHrpeU0EKFG7uIGwU39Cb8uOQs9fuF
         adRu2iBGy4ETFQySaexQMyCWT1Z4Er+ExRYesHpODp2tQgrlStDfjYMvwgxc/pPi+5KR
         LkMJXgYRtt2mY6/XUr6nMYNJSPdwkY20CzzsFV2DC5RtO56vT7ePY/+RxwQx0t+TuEpE
         Rvrn5toja145UCeQ+wAfgyu4vuh2ku8sLSYg063+/ndV+5WNuRhmNYshqkqUAJIzLzC5
         ClZQ==
X-Gm-Message-State: AB4q+uEpnQm8WM41uKFcba9kEZeywZskHICk9jiZYxegoDyKIdnmfMKF
	cNq2zDmzTtAUnb1ttQfJGktJ8q7sT2sj+WJHZWuLesp5rmVYVgTXnXTs
X-Gm-Gg: AZFdTZenK6dTL5Y+D/bM+qJAK+Gt96FwIPgqrAxkyA0bQw88ti9s+Cr1wZ4wFW3Y7WV
	1WMQQOJIJQw9ndNdoZY6nDadJrI5bgoLD2qFfELXN0uuHkmREJ40WglgZ0IWktbka8Z8lQK+6I6
	ocKoJYmSmbtnfB95TAvum9p7Ux5RHvO/32aV7Gqi3xtYY8t17AzjfnImdeb7v2JrR15ANabXgwQ
	q70lFsx5nTPGlhJpoYu/BD1aMCxIFcFQlsw9BwXWXD35HRtX+gxnFSGlGDUeG38oFSaFjwAXDRg
	EChRizY3khEsEbt5FQNqeaM4VfR1X2wCeRb1CIuK3OUtdOhqFuk3CH99O29i2HTnjqwBgxlUqbA
	OfFxp1hJwgvqeryS8yLH5xVz9OG9wniviZ5EbB668bfWidxxvK4BzOELdPqkgIWCBObqPQy21aE
	PpwcVh8FPRTeaWF5cXdNEv9q0CQm2Lqgo6tYO8FsATrkllF3GKCyLJRJdCtQWVLubvMq46TckMS
	7PYvR4KWEoAfECRIx8QDWfAgU6b80M55sNpx8PQkE59IAp0KdtBZwSEad4nC7h02IGEP4lwywXI
	NkZFGX6/5j4z2dnTyYaPt1SwObpM+mtbuUWZtHjlFdNxFLU=
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b5e06a46b0mr2462047a91.52.1796402204024;
        Fri, 04 Dec 2026 08:36:44 -0800 (PST)
Received: from localhost.localdomain ([165.101.49.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm4682299a91.9.2026.12.04.08.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:36:43 -0800 (PST)
From: EisenWalds <aerovynqueque@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	EisenWalds <aerovynqueque@gmail.com>
Subject: [PATCH 2/2] tracing: Fix sanitize_field_type() overlapping strcpy() and word boundary check
Date: Fri,  4 Dec 2026 23:36:30 +0700
Message-ID: <20261204163630.17660-2-aerovynqueque@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204163630.17660-1-aerovynqueque@gmail.com>
References: <20261204163630.17660-1-aerovynqueque@gmail.com>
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

sanitize_field_type() removes __attribute__((...)) from a type
string. It has two issues:

1. strcpy(attr, next) is called with overlapping source and
   destination in the same buffer. Overlapping strcpy() is undefined
   behavior per the C standard; use memmove() instead.

2. The word boundary check used isspace(attr[-1]), which skipped
   attributes that follow punctuation such as "*__attribute__((...))"
   or "(__attribute__((...))". Check for identifier characters
   (alnum or '_') instead, so those forms are sanitized correctly.

While here, compare against the buffer start (ret) instead of the
moving search position (next), so the previous-character check is
skipped only when attr is at the very beginning of the buffer.
Also cast to unsigned char before isalnum() to avoid undefined
behavior on signed char.

Signed-off-by: EisenWalds <aerovynqueque@gmail.com>
---
 kernel/trace/trace_events.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index b5cbdd31c..d7637eb08 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3605,8 +3605,19 @@ static char *sanitize_field_type(const char *type)
 
 	next = (char *)type;
 	while ((attr = strstr(next, ATTRIBUTE_STR))) {
-		/* Retry if "__attribute__(" is a part of another word. */
-		if (attr != next && !isspace(attr[-1])) {
+		/*
+		 * Reject if "__attribute__(" is part of another identifier,
+		 * e.g. "my__attribute__(" or "_foo__attribute__(".
+		 * Checking the previous character is enough: alnum or '_'
+		 * means it is still part of an identifier. Other characters
+		 * (space, '*', '(', etc.) are valid because C allows an
+		 * attribute to follow punctuation, e.g. "*__attribute__((...))".
+		 *
+		 * Cast to unsigned char to avoid UB when char is signed and
+		 * the byte is non-ASCII.
+		 */
+		if (attr != ret &&
+		    (isalnum((unsigned char)attr[-1]) || attr[-1] == '_')) {
 			next = attr + ATTRIBUTE_STR_LEN;
 			continue;
 		}
@@ -3618,12 +3629,12 @@ static char *sanitize_field_type(const char *type)
 			attr = ret + (attr - type);
 		}
 
-		/* the ATTRIBUTE_STR already has the first '(' */
+		/* ATTRIBUTE_STR already contains the first '('. */
 		depth = 1;
 		next = attr + ATTRIBUTE_STR_LEN;
 		do {
 			tmp = strpbrk(next, "()");
-			/* There is unbalanced parentheses */
+			/* Unbalanced parentheses. */
 			if (WARN_ON_ONCE(!tmp)) {
 				kfree(ret);
 				return (char *)type;
@@ -3636,7 +3647,13 @@ static char *sanitize_field_type(const char *type)
 			next = tmp + 1;
 		} while (depth > 0);
 		next = skip_spaces(next);
-		strcpy(attr, next);
+		/*
+		 * Use memmove(), not strcpy():
+		 * source (next) and destination (attr) are in the same buffer
+		 * and overlap. strcpy() with overlapping objects is undefined
+		 * behavior according to the C standard.
+		 */
+		memmove(attr, next, strlen(next) + 1);
 		next = attr;
 	}
 	return ret;
-- 
2.56.1

