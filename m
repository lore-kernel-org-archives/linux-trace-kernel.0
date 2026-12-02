Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174050;
	b=QUvh0Pw8wWKFTP8pxWWHATgz6IrjowrXe0TAUkQY5DOQ1yAgWOvq7RDdNySIcJssTqI/
	 m0Ffh8NxhRIeo1Eem7ug5CO2z0svCf14ZaVCiaovdTEp1kEgqcZw40Us4hfRiPxvVU7mY
	 K5sPpf2GwBAaEJeWf8/c6J3+9EBWJJcMhiiMSUFQNJkFsQJ4WLcd+gdwLdZpSxpNJaYkT
	 M5eQMybUjw3Z1TuegMUSuS16j/b5zk1R9oCxU/WdSEYbogpP1Dhocm/P3EG5X7A/g2m/c
	 r0KbRruPTqNNeV+iebscqhq+AKpr7s5ER8+YKAWO7/oIgpdoq2Prcc1BA5+toEwYPuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xtxNDuxabYczVsqsPUxgU8lx6srpTLfk7vRvTwB+o0I=;
	b=V16gviKkklKCngtCkiecFtMsepfcIYFOXv/7kRImHqHwdI51QGfWxh5I8Cxfa4wlrQFu
	 OyYIPZ2w5g8PT0uOOUvYU3ESTaXEyxzmJYs4SiyAdLqDYoGC8v10GiXyopNf6MjIa92Qq
	 Pp5xElsbn3B4CGme90tytqQ8bN3zOz+1gO2+gpSBsbu9A6dKsylhRboOmBLVfJ7NEBQ/U
	 k6IcJRzZw2ds5YqL7DgnscVwPBw7WZEKs9wGH8d0bMgPtHqi9Ec+OS4yPsoTRY8fvTOy5
	 0aCllUa7bfWIle7nircTTDS3pasKAiJDoJ2WCMPcjzupUN0uDOAVWt6RRKbGFaM/eNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wic1xoI3;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C83606A31A
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wic1xoI3
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so115673215e9.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174048; x=1796778848; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xtxNDuxabYczVsqsPUxgU8lx6srpTLfk7vRvTwB+o0I=;
        b=Wic1xoI3POJcwhl5VqJClmPBW5+CqXbOPP/6NB1TO+vl2Nf7qno5djWwDKJwFLS1mI
         5cjrqlCjLVZMbzQWhIIKEXkAeDalf3DmmTqb/zWcIP9cMUzmSm4ILSkuV56iL7yVOPun
         5R0jIVsa7Q6iQ+gJSltybqUVJxohQ1IOJFTQOmXEus0Q2gDI6JQVCb4tFBbsAV6IkGpb
         CUPs92GMaOKYKr6xgfMTsacLn04JAfOjyeaMObACKr052z+cfEYgzjTObkh21ukG8un9
         VxQ1WSeKoGdymTANpvSUEkX+lpevdQs84pj9zkhxee4+LKx2IU8x1RYF9YP6cIQuYlCX
         fMww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174048; x=1796778848;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtxNDuxabYczVsqsPUxgU8lx6srpTLfk7vRvTwB+o0I=;
        b=2B5epn1DWaTlDOR5rPln2BjKGx4I4yL6WYYkemqqFOJQEkMrId/gPTb1WO4bxU7cNT
         w1zPAo4IigN6cNQ8LkU49pPvzS1O4Ot6KUVzYYmE93Z+SLonWJWXcx4SssDOGSkigCsI
         Kvq5U85Fb8hRsDFyIkau4WmVlt3BmULPYjWW1alHhtAT9FedQOjHr5tkF7voGHbfl2Lg
         y5QRahXxNJ6eVICELzqko+9b7/e6Umx700iLs4ykLZVtFWgvYBRXUsHLuHe6Y5RNtqfn
         wlXejfOP20H1AFn5lgG9swNgftfuOixQHn8O6gbBPx4rHApRWFwWwsXLyrxPZG09u9bN
         SNIQ==
X-Forwarded-Encrypted: i=1; AL+hErEmgaaPXHbnne+07wYcZwGQVSkY6ehSVMCCYU1yCoiz05/q1vta53WNG70tj8lM1yTie1VuEWbQL9AVDJOKP4AU46E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SfBZmtrPlus5t9VrP0XDBP/MM2gGWiZOpUoOwrhM1Uj0sS9H+
	HBEOpktq+06RmsWTW3nGyiAGgdjWffrzv0ffaJuifcvZAOmZv0q/XnER
X-Gm-Gg: AZFdTZfsUxhqtnHS0edA01F963KpBxlxp6LTUETpLyWe2lzm91WzbQ00uigA78okH5G
	KsFeWJ65E13zz4dqMZ9DfpU55kzV/VeUNXHCMaFRgZSLlrYu1ogzVatbnDXJ/x7nbUVkKtTELNN
	jQZhwxZEiL1rvgY/fFbFlHOafzrOD3z2MsJDIlawHkcCnrB/4T6p1nnxc4pVvID5KakZjYlBvGd
	pYsEIhksTWltCiYO3drJhKGfytBmIsiBVxp1vxYwni3WwvOvStbi6NhfCWMYwIwM8Xst7VJ6Lnz
	b5zuWYFRHWteZLOvhn9YvQ1pCK2hAv6JToDMzF9b0WpRGly2y6Csac+wxeuRThfcbyaZ9UOqmOn
	DD4ZTEyeFsw6YVuzedrd1/RzMi2Ha/OfEdQemMpDp3NjKb8Uw7LgvwgLqB5PYD4JJGX03U35L4+
	8JVlguX2HX1RkxJIxjh32PxvxP8FLdLCZUdocNkLwivFhH/heP7vN0q52LRPDcXdY0A/Yq+4SeM
	urTKYxhU+IlvUV90UoRoOrbf5G5BmEgtBAoK7FiuOx0ntSkBIXVDB+YFxsjjlHqXvsqHRiTuRgo
	USQEtWuzfmLqlQ+8IzEkXl3ofgIRrDiuPgDGgZdm5sDUar90at8XG0lTJ2o4y1XxXlo2KPlnUQn
	ci7UPFMvnnwtYxF5IcuM0tgzPR6sjROySVBLcSum/jda3KpCCYlnLgQceDMoqQZ/cKTlNc9xGEl
	BwLBVPTFndDVXRyUuP//MLDZ1LWa5IU9mf4y6asHcOTtozuh3wF6gReEafDkHCriflQns=
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr720292215e9.32.1796174048171;
        Tue, 01 Dec 2026 17:14:08 -0800 (PST)
Received: from MacBook-Pro-von-Karl.localdomain (dynamic-2a02-3100-a5c9-8d01-34fb-c870-a93e-3922.310.pool.telefonica.de. [2a02:3100:a5c9:8d01:34fb:c870:a93e:3922])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1940811905e9.4.2026.12.01.17.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:14:07 -0800 (PST)
Date: Wed, 2 Dec 2026 02:14:05 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Wen Yang <wen.yang@linux.dev>, Nam Cao <namcao@linutronix.de>, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 04/14] rv: Disarm HA timers on the storage free path
Message-ID: <aw9wgJEnSZE9U6eT@gmail.com>
References: <cover.1793900349.git.wen.yang@linux.dev>
 <0ab3632933008e028855e158b4b978881a2715dc.1793900349.git.wen.yang@linux.dev>
 <20261130044335.31832-1-kmehltretter@gmail.com>
 <a2ae62be718eb7401d19a4fd3b70a8e54198ec54.camel@redhat.com>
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
In-Reply-To: <a2ae62be718eb7401d19a4fd3b70a8e54198ec54.camel@redhat.com>

On Tue, Dec 01, 2026 at 08:30:03AM +0100, Gabriele Monaco wrote:
> > da_monitor_destroy() also needs rcu_barrier() after this loop so
> > in-flight da_kfree_cb() callbacks finish before teardown returns.
> 
> In theory, yes, but I believe that's only relevant for RV monitors as kernel
> modules, since after return they can be removed at any time.
> 
> Currently, we do not support that.
> It doesn't hurt to rcu_barrier() unconditionally here, but I'd say we can have
> some cleaner and common solution once we support monitors built as modules.
> 
> Or am I missing something else here?
> 

I was thinking about disable followed by re-enable.

Storages already unlinked by da_destroy_storage() are no longer in
da_monitor_ht, and synchronize_rcu() does not wait for their da_kfree_cb()
callbacks to run. 

If a timer is still armed on one of those storages, re-enabling clears
ha_mon_destroying before da_kfree_cb() cancels it, so the old timer can fire
and report a violation in the new session.

I reproduced this with nomiss using rcu_nocbs=all and delays in
da_destroy_storage() and da_kfree_cb().

A timer from before disable fired after re-enable, and rcu_barrier() in
da_monitor_destroy() stopped it.

Your dead flag would have prevented that. But with init-once timers and
unconditional cancel on free, da_monitor_destroy() still needs rcu_barrier().

Thanks,
Karl

