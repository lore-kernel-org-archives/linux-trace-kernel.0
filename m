Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584679;
	b=0ghmiDxpa43LgcqJkMEgiy50TeeS5qq5dp+o2jFRJOWvtSoQlpo/adsbaUYJeor5n8FT
	 PYUHZ9xzpSC3/qouq41mBBNMy37gglMhKayJFio0Fo1fGxBbU8uueG8b7NOKLz4wxwUsA
	 G3ld9xJ19RLtpoP2pY70cWx+zeRBaomXBaKJNEAAFR01rVheFAsfw9anXk7hmoDS+frjU
	 3Y2zlKLWnTnpIs+tPO4kxFwO+kqoDRIi3AdXlKnst+D25TplczGqf3z88pV/LFy9alnvG
	 iqL6doQhye3cXSeNpKKo8ldbglPcW6eHCwvPJOsMcBcnh24eelQOQkB0LxxPRTAfyRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584679;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
	b=iYjlxG5bmOOw4pQozOqYXYow01j83lStBYlC2z71MyEsEr8D0Ontu4h05W8FzM52176q
	 rK2rwoU09yF1IH9XY4wROrTWOnPgEcDie8qIX5h6zmqdWyimSyZT5/g5/tWFmpChnh053
	 w2xwVsV7vKfZTxUUnruZzvfocXhQvmcIjNsXCKciCE9kWHA51EjmDsxLXrHauyCGxkhDS
	 QPk/ikTHx97dN2mbGK4sw2y5qnex8KaURX2VHzlYcqRTunsOSdVg04K4HgsOr4gJ09CGs
	 1j6XjUwsNd5vbWzWTbzTKb7W+BkXvBXiuWO4OWcQ4JrU3gRMea1sLwYg26sAj4a5klg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FB6606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5804a635d4eso8071052b6e.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:51:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584678; x=1799189478;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fHKEKHdPjoZhYVJRZoCAKKckDq3mCm+7VXF61UEPMbE=;
        b=LBKo8lb7G9L1EskefBNPc0De70CwyVGRB9xdjc7F/x1rSFr+s9CEw85aYuyFpn5z+V
         wBVNNyA8BGDSCO0JyNo/5Ni/LJn3AHESTnz/bD19+h1W+Ad+Aq2uAGjRhVvXFTBhZb3C
         tT8oFYdF7ii9vKx5ImrxkcnLf+YzX0ok7JPS5+ULk7+GXBvteGOkAw57Lg+j7E1vgE3x
         Ne8RYKp18travY8jsOhTfH3EigaPOj9a3jKi6oFFwsPeksu78VS/5QVut36YTSXku6HC
         P2EPImB+EuENcnvNcCd3lvShnDHCLaPV82NPTsK1bYgXJ6JgM30e5TVOELh9r3Di2djr
         pV+Q==
X-Forwarded-Encrypted: i=1; AL+hErEpf0/+NQNItq5p/33QzrLzhocSXGsNd835dyPSb+BzGaP/43owjvA700bjZ6D4rKgDb8OzpGLoaOJnVvfXrQewtx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6OkQcpR9M3tQhoOatvPgHSnHl+X8nooaQi0+ktIlQBhQXCR3P
	tRJlexiqpzmwpL2HGVBPX5z6nnJUQdluXfwmdoPSqnZ4LWF16ier0EMhpp0fNZTP1t1dVMyU9U+
	h59v33ldHToDiDnVOUFH3lOw4NBicMH9LS7b9OA+mu2xMfbWcHwDjfGJW0gI=
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:4f24:b0:539:4d53:170e with SMTP id
 5614622812f47-589a4a68f04mr20864348b6e.43.1798584677840; Tue, 29 Dec 2026
 14:51:17 -0800 (PST)
Date: Tue, 29 Dec 2026 14:51:17 -0800
In-Reply-To: <6aea6d67.1a5b5d80.143fc4.0003.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b343965.be6d0952.1f44bd.0021.GAE@google.com>
Subject: Re: [moderation] KCSAN: data-race in kcompactd / try_to_compact_pages
From: syzbot <syzbot+212c2d1f47994035cf7f@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, hannes@cmpxchg.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-trace-kernel@vger.kernel.org, mhiramat@kernel.org, rostedt@goodmis.org, 
	sashiko-bot@kernel.org, syzkaller-upstream-moderation@googlegroups.com, 
	vbabka@kernel.org, zhujun2@cmss.chinamobile.com, ziy@nvidia.com
Content-Type: text/plain; charset="UTF-8"

Auto-closing this bug as obsolete.
Crashes did not happen for a while, no reproducer and no activity.
