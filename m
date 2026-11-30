Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013360;
	b=q/cy8731AcfmVabhgk/3llrbRH8TlTk9n865yqaobrPmwJkQ9Bn9XU0sZk3NjfSI7eWz
	 NjM3tTayg1H2JuMre5z1yfKAWOFjfd+DgMAj10TpFxLlGbrLwtl7vN3flGsxLSpvzMk2x
	 GrhK4tvo9ysiCGnT19y+Rhzm3EK4HrJ0fBdFUBh9scTb8BrJdE1z0Kq7BicMWEf5i9Ijh
	 aszVL8HscpZa18nVOEhrhwonecTnhbQ6No2PH0x6ZZW+2Ku/bYwmhlUFSLg6IA+xued6b
	 n/Zunab03sU97U2U2dbXzAjeWj04TCTFmiq54bVYGQu0bbh3y1cYPQFuEf7OeI3IikQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KK2Pa7lAgIXm4G1UmrRyFYLG23lCWcrOnmvUplxGf9Q=;
	b=NlAsyxacBu9Yie49ln6ewWVh/4TVN7m8Ne8BMr6fcuiXO9q97a1t6QbJmLE5QQKmv6DV
	 9CHuOpwxmaOXvEMSD8hsCttzQAfC3nGxUnu8Ecc3RA9U/yRCephV2Lk6LmavSbXNkXgFU
	 f4hfd/oLuCKudFs3/oJwDN+ewaXMCvrIcFMKkmtVjvc0bPRKitlbBQRfzs3Bdvd+HCNo3
	 NAhsltr4yb8O7yAMQMc2q/vT+S+UFS/CTiTHY9FfesVTYKsYo8YCbgUvGp8Ejs6Du2LBb
	 2Cf8k0Qf266qHSHQRsw3EOOI/SAN6A1ljCo0m43Tn0/cPl1gZo2kkQ3xbPHgFHP5A9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9SK2Xvk;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D492C606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D492C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9SK2Xvk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so85580705e9.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013358; x=1796618158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KK2Pa7lAgIXm4G1UmrRyFYLG23lCWcrOnmvUplxGf9Q=;
        b=M9SK2Xvk88D0l8IOLg0m1BOaBmVL82Oaat5ouciWXeC7w49IBVYrmzEIgpN62DLkTL
         F3iPVcVitJR1wNfp7amGn7lWNbwV9C+xX9I5xMRdw0OOrWYYm3pksyReiAwQDANR78Gg
         yJJsRWq7XiO0cA/LSQwZDbiMDfYigWuzAsza3jjtsxkUQK7L4HSJPib1pGW58poxpEfI
         995Kkffa30qp01Ry0v5mulW15lXkBeJnZfIE724iI4jDXZWqSed2LU/pHfaEP+HFpGvs
         pNb0m2XNHGZerCuzyPSjnF5RVyzTQAZnh8EUYWr0BvGH52x7TU5KWJjg9qMdjKo+KRwE
         AIIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013358; x=1796618158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KK2Pa7lAgIXm4G1UmrRyFYLG23lCWcrOnmvUplxGf9Q=;
        b=bDaByYzeqrqLTI5uAqwScOXLxLJdPj9e0qal5nfBAFQh46O/gpRSjGc99b8l9w+Csq
         D6GgA0jpYCjrMl08zPmWbJugJtvipZBI+fBWmKB4Z3foNxlT5VOEvywdFIcpx4lqK38x
         OMgFZqcNG7JD1wXO+PTmJMBmLGApNJz9NYEfXenWkWallLnaE5sBulMs5Wk4FmzuHKhj
         JlLhEvFcJgGPON1NJwwG0IhlMCOBQQNv2Le9RTeHF/4nlESv8c7kAFWchC8P8XEFMaSH
         pGJ6gK3pOyLsA0w6EUGWR6ha6QwUllO2L42ZFoIB4aTWmsiNBQeA8+SIfuuX2YqgJi4E
         xcbQ==
X-Forwarded-Encrypted: i=1; AL+hErFgNcuZONqJqH07L5Hp2f11S3v/rEOPgQvktBXAQa93F594Cz/LZqEVUN0sulQWP7G1tZKO+3VlaLoVzwGhz+IACxU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SlfXV34SGy5wJsNnOG83iTdW2EhkmZhGdj3XSKd5HV504NfjF
	tkh2EDGQe/XydDjoV9VjXJAItGJIp+R9oGaFY26WrQZIxhKzYmH2pgd3
X-Gm-Gg: AZFdTZdIysUN//1FSGWhDeLAT5dKMYeciWi1h9gEiCe6p4P3KRre4+0aCjcs5DNPUcj
	3ZUYM9IaUMtpnzESGXRfASfF9S+4I1kJkWMMANLSjg+LoiQaEQo3jCDZzE/RbWSFuUlyhxj/u+l
	aHwEJYobr8owYjKFHK6RmBKpIYgOeUuXjQGjiFxUJ5rcD8EsZqId8FUHxSE+l6/CcPh0pZ09Eyd
	u6mk9zMXERcOwtRSQtG2I2dlc5gg0a+DD2dw5wC/gwVXPzZZrMTiDfS7YdRN3ss27nKKP0tDY7h
	rgIaP76qo1YZ8c1f52JXqiOjHbccpHGSUgO1fvonGtMLTIkVJgaRGR+bxie8XxWxAKZPl49TADS
	oGHx4+2IPs953kDD8lR9J/wCN1IiMgvBPqf9BhEKCuv9DH9fZt0kd8Y4K2ewDvhPh6J6OVwAj1d
	9GhfTtqV9vxFfwhJ15/C/cdGqJ5Q3aK8Cq+qhiky8vbYIkdHs3e5KzL2o1SpbIJzD86n1hJDG+Z
	+fjJYs0f8KpR1hPz1V1qOCnz/shCXSsjG5l6hYpwfziLfLpUo/eeU8p7ZailmrXPmOYeje6JiLk
	/X1MibXfS1QCT/qloUItVGxN46fyWMQcx2V4M4kpr1UX9IW/rdV//WdsIUHehtx8CiTKY8wvITE
	r8ueuqhAfHsAu2LpfWWXUj63yhP0WW+bKykTzFIDyCjr53bH49mK34sYx2XQMbjU4x6DK+6w=
X-Received: by 2002:a05:600c:46d0:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bb88817eb2mr663329125e9.19.1796013357722;
        Sun, 29 Nov 2026 20:35:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-095-114-224-004.95.114.pool.telefonica.de. [95.114.224.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm567065005e9.2.2026.11.29.20.35.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:35:57 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Wen Yang <wen.yang@linux.dev>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Gabriele Monaco <gmonaco@redhat.com>,
	Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 02/14] rv: Fix ha_monitor timer and invariant underflow
Date: Mon, 30 Nov 2026 05:34:28 +0100
Message-Id: <20261130043428.28631-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <f373c9fd1652b4c5789fddd83a18b9e6e350c588.1793900349.git.wen.yang@linux.dev>
References: <cover.1793900349.git.wen.yang@linux.dev> <f373c9fd1652b4c5789fddd83a18b9e6e350c588.1793900349.git.wen.yang@linux.dev>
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

On Fri, 6 Nov 2026 01:49:02 +0800, Wen Yang wrote:
> Fixes: f5587d1b6ec9 ("rv: Add Hybrid Automata monitor type")
> Fixes: ab2900ae252b ("rv: Simplify hybrid automata monitors's clock variables")
[...]
> @@ -351,7 +351,11 @@ static inline void ha_reset_clk_ns(struct ha_monitor *ha_mon, enum envs env, u64
>  static inline bool ha_check_invariant_ns(struct ha_monitor *ha_mon, enum envs env,
>  					 u64 time_ns, u64 expire_ns)
>  {
> -	return READ_ONCE(ha_mon->env_store[env]) >= time_ns - expire_ns;
> +	/*
> +	 * Compare as store + expire >= time to avoid underflow when the
> +	 * system uptime is still below expire_ns (early boot, large budget).
> +	 */
> +	return READ_ONCE(ha_mon->env_store[env]) + expire_ns >= time_ns;
>  }

This depends on patch 1 replacing ENV_INVALID_VALUE (U64_MAX) with an initial
reset. Without patch 1, an unset clock holds U64_MAX, so U64_MAX + expire_ns
wraps to expire_ns - 1 and reports a false violation once time_ns >= expire_ns.

Because patch 2 has Fixes: tags and patch 1 does not, stable could pick patch 2
alone.

Could we read the stored timestamp once, accept it if it's at or after the
current time, and check elapsed time otherwise?

That avoids wraparound and lets patch 2 go first so stable can backport it on
its own.

Thanks,
Karl
