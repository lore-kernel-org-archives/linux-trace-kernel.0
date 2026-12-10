Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899921;
	b=vfjH//WeWDboXA5M/P6m5tbP3HpoA1Tyq4iVffcM/N1Ix+i/6HxRPzdCa4DMk4u92hce
	 wLtb0Zar+igRw5UoN/tu4ngx3Vr658emao2e2Qq+LMQjKYhMEVaKetAQJk3pHOEEQD2g+
	 okoxjE4xdDIcNk5E5BBNugvbyjy6cQBvHtQkvEpq+3YYnBhp7DLMS8x2Jh2jmbc0XkY5z
	 BWs/5aLN/e3ug85Sd3rYWbFsNfhb8CHb7Nht5ECYsVO/e4CuTIXoQ1Zr01AmIzT+DyEiK
	 1hQHXXSVTEWRtLqaGYB7jQ/wCyPYVqLYLI9SCBvKeoIkGT9wmPhwe1KSuv3N4waotZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pqoz4Z+ABQtNwoboB9i39941c0g54DNEU2yFqdOj74s=;
	b=3+AcMreqRA2WPVfDAQRWtoXtzoEodHGFPhsHmIXGHtXKlpC9LSh+IJlr/rPQepqlzsFq
	 JHNLYHbxp4fNoxuxSZ1eiMtma0hHjuJjaplehhWQZzp/8Nx4hVymH6+m0QomT9zEfEwHq
	 BzUjVWV1x+U1XOWbRl4hh53YtOF0YeUIXbFmhJZ5IjixirZPAbJTTPsRXKKggNVn9ThPv
	 ZsJStUO+ZdZOvA9tdNmzBS3Gxv/Ct5tWQm3vJDf5fLDDlaA4fDlqMPfANGP4rQ9mzj6PM
	 sDttlp88pw0KmhKoAqJZ2BoWsZAIHHrVbk8m7ZAUkOUAy/GSbzy31yo9Vnh/Wkr+QzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O7bRO638;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65107606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65107606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O7bRO638
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1094922f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796899920; x=1797504720; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqoz4Z+ABQtNwoboB9i39941c0g54DNEU2yFqdOj74s=;
        b=O7bRO638GSCwuRKqM7GxKuSa+t9ItmAh8hxqhMswVS96ZLD1Kj8fatmSW9gCfczB2Z
         GxvpzAJt5+kyPImYglpcpTo6avFY3FD/UhCTT8i+2ZbOMLFNPHt2IyXpVbuIIAdxV2u7
         EvGQQchsIp6eFdwmU3kdXl48DcU7hut5pTXe6cUbUCLsIATae6i4oC8nlFzQwzwGvT/w
         9hT0pOetovif/f9CejsUBx13Fqvd/nMZe1J408cx6L/iTrY6TwQcdrCFG9c/Z/HAkKzJ
         3Wqs1QpMchT5tJW2MnxEl7LRup6OrWnwp3o6K+fqyJebYsj9z2YR9EwPV745L4RpKhbf
         i3SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899920; x=1797504720;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqoz4Z+ABQtNwoboB9i39941c0g54DNEU2yFqdOj74s=;
        b=YoXOdxG1BVJYVEne6zRsgGh1lKkuOxMErpa/DqwvNz4Ex4T83b8F5qSagHezBKwW4p
         dT1E2sbLR3q9Ikb/hTiq2eLnbBbunnh+hmPthuvVTP6Y/57euXpxOb5IAWDU3ZxHuX9G
         bwZJaPEzn+OJ1ZiUsRaCR2UWF7stdYmaTkpArdcz6W+h4av0LZhJdgLuNtQbwX6lUsCn
         1HAOztCflmfj8ry6Ioune4ixnGhrDqU7nSdYE01dnchvaT3vo3+c1QvPcicxmNvVooWA
         6JJJ7Hsm+xUQNuj7ioZ4gwf3tw7iWcggkJGKgZO1G2ET0Mo2wUKyhQM4HuHPIud5lnoz
         U31A==
X-Forwarded-Encrypted: i=1; AL+hErFUlJfHeOtE6fRAnTtFvfXYE/a/rRVarXupOKB4W8HJ5PVWEiJHaHNNWEisgO7FWyqZG8U2nqguIe2QyfsZuTKWYcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx9q0E7OYoxW1P7tVkCewUWNcK0JBVPjEqeVWxGfOVmIE33wOF
	ax7epBaEpjgv/yqUj9cO8p58j1FRyUsYylIDqldwtwZ1smOJmcEzT5WPcejuSO8shA==
X-Gm-Gg: AZFdTZcnHyoQ9+Nk4dHTKrTWs6bAny95ztLiyHTr5FMvNQT4UvrC55EXyIYTRpLXhhk
	AZo33C11aS9wMdDmpDn6DaFqB7a3HBP780GzI3fnyw5DCrt9c7CGG+iubWMqeXd+7NXRvRHcyLS
	LTZSUUg3KDkrXuG8ItGqGSBJOFqbGZ3cVjsgPs6WDSbkNh3ezzsys3n5QDPRGDn+2MvmJmhf9na
	xw2mXZGE1tAJqf+XaqfBmyHJSF1RNNAdMgoV6ZQTjETS5R29ekPktNp7X/KdNc30lIs2Gf0fi2d
	VMzKFo/n4I1W0XCgeVpjFoEgU0qEl0u9VSpTpOz9Lp+W+WBYZq6NddpfC1tvGb/pTZa6pCMxnrP
	bADWvZSNtxSPmt6GnwlDmcJxYARlSXK3mGtL574u03Jp40We0YRHtR5ZRbMwn7PH1uKMI4eUWDY
	Oklxa6hfN/20WAhMqAWR8EPao4xpCU0L3ag8lOSoQVVzqGcpXiArhF0hMUXjY3sZw9t6O/bn6+U
	ngcsG/IsbhAUF0dxQFYwQYfKCEPRAfMncRiCLQ+0jD+L9WZna54gyPhPLpVujpnhZBwyrf1p7TO
	8f4EP8gzggpIa5wS+9BuOhZVqgF4ITTHM2PugZKWQXHQHqWjnLVikKC2dBH4O6ZGpn8aQl90EW5
	Ou9qIVtDJic60HaUKhfpyBeTZrkGf+KfBl7ixAHGo6/4=
X-Received: by 2002:a05:6000:4556:b0:4c7:d25a:640f with SMTP id ffacd0b85a97d-4e0453c7222mr6864526f8f.17.1796899919342;
        Thu, 10 Dec 2026 02:51:59 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm11254087f8f.0.2026.12.10.02.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:51:58 -0800 (PST)
Date: Thu, 10 Dec 2026 10:51:55 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
	mathieu.desnoyers@efficios.com, kernel-team@android.com,
	linux-kernel@vger.kernel.org, leitao@debian.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] ring-buffer: Let the reader spin on head page
 update
Message-ID: <axqES92R6MrB5C3n@google.com>
References: <20261208154602.828769-1-vdonnefort@google.com>
 <20261208154602.828769-2-vdonnefort@google.com>
 <20261208165141.5016f74d@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208165141.5016f74d@gandalf.local.home>

On Tue, Dec 08, 2026 at 04:51:41PM -0500, Steven Rostedt wrote:
> On Tue,  8 Dec 2026 15:46:01 +0000
> Vincent Donnefort <vdonnefort@google.com> wrote:
> >  
> > +	/*
> > +	 * If this was the outer most commit, it can now reset HEAD_UPDATE back
> > +	 * to HEAD, effectively releasing the reader.
> > +	 */
> > +	if (type == RB_PAGE_HEAD) {
> > +		struct buffer_page *prev_page = next_page;
> > +
> > +		do {
> 
> 
> I always get nervous with loops that can turn infinite.
> 
> 
> > +			/* Interrupts might have moved the head further  */
> > +			while (!rb_is_head_page(new_head, &prev_page->list)) {
> 
> There should be no update hit here too. We should probably add something here like:
> 
> > +				prev_page = new_head;
> > +				rb_inc_page(&new_head);
> 
> 				if (RB_WARN_ON(cpu_buffer, prev_page == next_page))
> 					return;
> 
> 
> > +			}
> > +
> > +			/* Try to release the reader */
> > +			ret = rb_head_page_set_head(cpu_buffer, new_head, prev_page,
> > +						    RB_PAGE_HEAD_UPDATE);
> 
> And here:
> 
> 			if (RB_WARN_ON(ret != RB_PAGE_NORMAL))
> 				return;
> 
> ?
> 
> > +		} while (ret != RB_PAGE_HEAD_UPDATE);
> > +	}
> > +

Ack. With the two RB_WARN_ON, we should never loop indefinitely.

-- 
Vincent
