Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614968;
	b=1NC+QUZB/MHQYYBFh+cxi5nCqXxIaYRyPgCvHanMi4edz03cj40jAFjFxdKa22jdkD15
	 lZA3uz6bi/3DOKiYD4jJAwuqQ2Lg3+urCLP+VklbZAJVImTFGWoH3h3yjKEbB2p8iyTvS
	 Df1zeG7G9NdQ4rAkZEHQo1sYNf4jnH/Ro3UDwaoVpsoqMy2CRkZ2OCl4UxGM+b0ngyY3t
	 YNYGoKnt4iFXY+SxVP1LrhjxuN2ROTLUqanlbQ88c7rEy/DBtCK94KvGmB1V3BFORnZCX
	 7oH5bX8BGCqleFFiFFH6Ln4TbtlJQKZsn1lr+C8FExzlvIOJrk3wsIVXBYVgu7CqZ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614968;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=RYFkyMnpOYpt5zOQ9W9yy/35B7XvtuvQC85gox5HWx42bVw0pSf8krTljOLHebw73Z2/
	 8ra/teKYH5Rqrxf5vPBDNdoaD2wCFT0h1KdXHuvu/deXEnfPij5YRk20TdpSVurf9z6Of
	 cJ3Odr3z9KKCD8ibymDyddMbLb2sLYmbhNPzEXW0hhkB4JcdEcb3sPuEzFUyEelFzn0nk
	 pAbQECY3Qjjgeg7iixYUgt2QeUx1hMiB5k2+FdY7mzPJc3SuwHp1SCMzvaAFs382j1Yhh
	 AC2MGzgOI26JgSSlyOAtX1z9jUVmhw+4Hmo4H7Rf0JMHcpuGYEt/k3OBVry1GzXDcnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409F7606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 409F7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so3322987b6e.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:29:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614967; x=1798219767;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=K4s0G5wzKtBK9QUSQgGwRSWPnBb5yPzprIxY8wTsjJRPQEOVqDTbMGbTsE+9RQoLFn
         stM5Ngx2Y1Cwx9NI/rhple8lU91MX17m8XU5JDAzffDjpwc8XuZFYP2OpsBhEorGrvgd
         PgRDQ+zMx6agrfCactCHFWDEDwZYs9K2ez8EdWoPwe45xdj7yAk3+HK0sffyoN7ll5Oy
         xi5xydIOeT8NnzTwbxhvMhQAis6ZqHKEdHTc8zs/qZUPn5ZHDrgNgk8IbcPOIA9/be8x
         sED2nOIUuM9m1RVtaX5Bu6G/833jQtC61eS7oGdpTjH0PbFACXDSRt4+t+r3gprMC0hy
         5Hfw==
X-Forwarded-Encrypted: i=1; AL+hErHqC1qkbpDFgahEAEMc22WZMAuts2DjQo9wZIyERzFd1J0WulXe+qhn2+dT+kKPhJAF7km6uUfqG+hlWNhb4BPs/vU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4JkUoaDfrgzMxyuk1XwQ8JG9kL+rtwuOzKWyoQUpaesBTYY0J
	ARTYUgq9Hi4RboTwfG40kn3/rnOHSBd5NVA7zjfhqcz8azzR9oiWvjTKxlxzx/KgG3GkZIJwQoo
	sSZ8VhMWMT2U7FrO/rRcakqF49GFMcXeQSILwba05uDF1eQFaYr6ccMLELDU=
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4fe7:b0:56c:b022:adac with SMTP id
 5614622812f47-583c00da5fcmr2368147b6e.26.1797614967292; Fri, 18 Dec 2026
 09:29:27 -0800 (PST)
Date: Fri, 18 Dec 2026 09:29:27 -0800
In-Reply-To: <6aa70858.f81106d8.2ab401.0038.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b256d77.32c8cf76.1cd9ff.0002.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in __rb_reserve_next / rb_iter_head_event
From: syzbot <syzbot+530af6f1e5c230588975@syzkaller.appspotmail.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	mathieu.desnoyers@efficios.com, mhiramat@kernel.org, rostedt@goodmis.org, 
	syzkaller-upstream-moderation@googlegroups.com, vdonnefort@google.com, 
	zhujun2@cmss.chinamobile.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
