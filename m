Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119341;
	b=bcFbxhwgSNmEODHe+BrBF2YGCC3zHgfSq4I1NGhYyc7OZJSQTqOIhVYLkmYUH0PPQ3cJ
	 lgsmiPLst39upyRc9KrQstFqXJL9Sdy/kR/CslKgsq21haCkh8cyx106ESaKffw2uV/m9
	 KWjlPK5j6Ol6PAphE4jlgQlBxwY6+3O3aLUIJvMS/xu1nVkIJyUiw7k/0Pzvm735Ih4FB
	 dar9XrCLjOlofX+F81lW5VdhMHWQ9xh4vG5Q/S0SXeno9OGBLTrsZ2cfk5b66Jb8CFCw4
	 qkPOxaKKB7RiAQdxIw+nVxkGnbofrpYHbX+gLFo7KbUytcV/7hoc0alTnkkxLksckug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=91FCSldoMWW9XB5c/F7UxHi2/9NzDOImLAfapE6gOYs=;
	b=wPovxZKD+mUYQQKAZb29+apfD6RtMSTmuzKBuiMFPnEws9yU5qYxaRRuGEG8Brd47Nst
	 EPBidOn05IDYhiX9WRNaDuAxG7xB1Loaf32AuOvVWX3BQsmvEeWGsMPGiKRWhAxKo9ao2
	 YPj88Qj0J5ka6nzvhy55zzqn89Xdwx4Vn+cpHe80SyBySvVxZDXCi5jSbjlyHVrzb8yZa
	 GweCNeFfB+igbTp3hcAQO27/CzYO9eieoFB/CKMktVZuxDBHGWc2iiQl/N9GCIalD1+ec
	 UBei2c4x60p7M3zc5on7rcCwXVip2V//yhRnKaP8J0uGgZIK3b2YizRV1OPX7j2+W5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="00/SCY++";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DE4606A695
	for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DE4606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00/SCY++
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so2673276c88.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119340; x=1798724140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=91FCSldoMWW9XB5c/F7UxHi2/9NzDOImLAfapE6gOYs=;
        b=00/SCY++PtGk3pbhwDSBHrFEVpINJFQFKnatVDgonJf9zwjpkwuG8uCQxoGP9yWn39
         Tq/gafmdHr0bxxxUj1DXgGqaho6qUCRohURPhw+BaKvZqudBVRajMWC+r2HsImFa2cqC
         +/XRw5ffx03CLMDSiP6fvElzmi59RxlcUyHY9oHvdJRtV99nqlUQJfNs9m+LQ+ZdKnl1
         nO5B7tqbz3OUdPWnwzs+1Fe3D8pEXFQdYxYOfVqpKcUVRxSpHJD8TDfucY4s5RRsOUm6
         knDu9fLzxpkkjdlhr2nOaIZupgqZ9aSjcp17Y+i8eIaQJ28fhUVu2OvmAWFX8CXrbD9V
         mTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119340; x=1798724140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=91FCSldoMWW9XB5c/F7UxHi2/9NzDOImLAfapE6gOYs=;
        b=OcpoobRC6MH+Uh1SoJEfcaHKSKUsjMGhfL7AW4UBIkZNtswk/FzpmcZtFn4hK6RVX5
         oHhL/fLoenS7SvHL+Dbdc4TvD1rNlRWkFCCdGgXswdTi0uEg3K0LKOmF5ZZL5S84aw6K
         h2A+xVf3qW0xKfqgsy6BGiOr4Ww3yD/Hb2omAGqKShkq9EBI82j1fjLt7+v5RISOJIBO
         5fUai7bVn3XhpvxewQURNZNJMsUAKmBQbDjEPJHh6CzUONwvfFC7FLa0D+271nk7OES4
         fhG1arclloTRzlR/yoxO6GBIWofPI+DwO2sZKWHblI4W9K9+8YQH1xgPzbj0l6bRnx45
         Rfeg==
X-Forwarded-Encrypted: i=1; AL+hErHLhT/IIVrSxQvg/m0Fi2k/SH0yBeNmO03pl8K1C+R7ttD1X+IIQ9w9Nl09VZ+6NUZitzJYhGozbGPSZYiozqXePWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF7UT7mrzyRIC1jTaZyMkw9VLASXqZ5opePbn+booySsbPfgsm
	8x7rqD6dQppIsdm9TsAv8K/aaUt1ByFW4Ue/YGd/qEz2liEJgq0KUAYH
X-Gm-Gg: AZFdTZfjltQCGRw/5MPNt5G5HrhoQQdwt0oWWougub3ZbxfaCsyq11kmoYcd641c6kV
	GwTIeW2C8hQenlZc5/kt7K4ke6LFnjFjDfRgWE1Lpx7L6xq7ZC0Lm5v3pZ9+UG9wJLQsHv9D4wL
	qZAMHVT19dN2NyPuae3vsRXArWpGqfsPfvjELZjVY+oYERdUhtVtfYzcgtGdDIRv5V2kLk70j7p
	iDD5qsIDKXjWRWV3yNBrHv3EpuWGDGyQ9Y0o4wtcAG6VyPNRE8AjfZlXsg8BTYv366XCZysmfsv
	eKJyYjFdIB5z4gI382wHyYuGNKIkjJDafc+JZ46VGMu5neGfjNrzaU2XWC2bfstokgXBOgAoMXr
	U07lKHGCSmBUrd62Yo/JUUnw9StgbBbcI1feNUkcXx6oJlVJn7ms0KYivz3OjFipCglEl34kjLw
	j2Udk86HqKHpK8YG0Tlo9twWBy9Qsf3Jbk69Soia/6rNzM7GtJgYps23ifgWQIKjEjVwJvw1C98
	bjH34ROAw09GU93iYDS34KIqPpAyQ0zqvYCGgZXEQ48SrVVmjuFQa58YegHRRgDbAJSK2wqavWh
	kQUvukpeoU128OOTWHU4ghIQAexXRSD6En/tFjIDrZUThA==
X-Received: by 2002:a05:701a:cb94:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1c9b7f9cef6mr8404271c88.12.1798119339877;
        Thu, 24 Dec 2026 05:35:39 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm48603738c88.12.2026.12.24.05.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:35:39 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] tracing/kprobe: Remove stale TODO about module init functions
Date: Thu, 24 Dec 2026 20:35:30 +0700
Message-Id: <20261224133530.1386156-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224133530.1386156-1-congnt264@gmail.com>
References: <20261224133530.1386156-1-congnt264@gmail.com>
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

A kprobe event on a module __init function already works. The module
notifier registers the probe at MODULE_STATE_COMING, when
check_kprobe_address_safe() still accepts the init text. The previous
patch adds a selftest for it. Remove the TODO.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/trace_kprobe.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index da80ccd0182a..708082050b15 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -972,7 +972,6 @@ static int trace_kprobe_create_internal(int argc, const char *argv[],
 			}
 		}
 
-		/* TODO: support .init module functions */
 		ret = traceprobe_split_symbol_offset(symbol, &offset);
 		if (ret || offset < 0 || offset > UINT_MAX) {
 			trace_probe_log_err(0, BAD_PROBE_ADDR);
-- 
2.25.1

