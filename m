Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849814;
	b=w7S8JUSd+6hmcqAy8XqY/5ctjmsc9bwyUsR3yzrIT26jlPVYChQRNWGMdZLYq/6mubbZ
	 d+e7kVfqAr8G0JSPIUxxHSQqpCBerZiHePgl+1+2tRtTGIYV5B5XFvOxwDxgZ5Siz8vfm
	 ZYnCcz+BWUY0aq2NXS69askLfgba021v/kCoy3FOmjQGu0SEvswyR3sLsnOZGp4uBdHCz
	 qwTTqRQH/LbQyU4FCPIPYK7c/4vK4VXg+hN6+nxmFwcR5sIvO/0FiO611nKVqjE2F+K8U
	 XIS5q2PziVddvhJxJ8Xm9xIsynMsNYmEQgwHGQrZ4mRT0AUavWi7mlfxSNkzdzS5sug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
	b=PQ5vjCLyYaVLBQwKIzZr7OHxelhH4CUf3miHWNbzJRBPWchOgeYUGjKFCiwthk40nBMU
	 D+CEkUOZ44PvKPu/0qhjApcE/HN0LAJPoDWD37ZGR6QYZowWf42LV9cqepJwfA8S0m8Xz
	 bj6NF2FYwOI7U+57XEfoj0pJtD/WcmD3Nb/P4TM4fYPIWwo5qe5TcNWGt2pUg2GEU5rjs
	 qAAuAz634lxrwNeyNHdqJNflqDFNlj+AOfH9nWj4cWgGYcj1tF0yk4N+A6kcA0A+DRxyM
	 gq4rAEHEy+2ukAEbXEGdSM4lHu6NkX5TB6LRRqvSP1dN8xyG5zPlcwx79YmV+k5j/ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEE2606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jHK6K7Wj
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so890723f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:56:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849813; cv=none;
        d=google.com; s=arc-20260327;
        b=NVK4+FPK6GcJXqwyOvx7nt+DK4D2P6aMjbsTk5dUYyg3JFEr6aDESIZPQgGPeAvMku
         5y6tXFDItyqUsRRqU2knichPJYusY9BmJrsq6O/I62CjFYfZyDB+0eC9xIZ+OqTfL7Mr
         HBqI+NCjriLmkxbs6Ff/b/7Bpht0niNVckLEUsmrOqtZ2SRHeNR7dLkjds9G9XF5of/Q
         DGLCj+LN/iztv6guGYe0tPQAWZJxHxQ6l76e1arDB94tWN+h6u7mSkW98KyMPXOesPrO
         xnunIN9oymbg7+OKBi6wkDwrpH4hAGMSdTfzAdUWT3YhEaUF3uYQTJzfnibNS6Goosth
         rqQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        fh=hGUNLls8WaSSvHV2vvxL8zukqLztKVEpkHJnyJAeBao=;
        b=s5m8dXbnI6MyW/8ZwN6YkqUOBG5A4gSFfL89P8u44V1fEE+2M6BzkjleSfbQyGCSK1
         RQj24QRPa1HJay8vYj5VHrwKaAAu/4qzrud24tG1KyaH66A5Ylv4O/YUf4hRSO57tjSA
         B79piU+NORuAfNyDL7vTHWPduYku6i2R+o3BB/0K67j/9p0eOZnstbTIc1zUSFxitbA0
         0JyOjHhASKP2MhI7jG0uF0Bz/CjRgiZDks311jOwy4KmOgDoXnmjSDH9HSfCQavE7pjs
         wIvwu65srBY0okErvNEGAOEPg+ZHLbgFA0uxPJbmYK0CXFdr++0XOevNKkMdBoTve0IE
         0TVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796849813; x=1797454613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=jHK6K7WjmKDY7jUX4WSmarFmoJfbZbhWBshNKTX+wTkDfiF5Fc1TPV9OOllRMwNrRL
         q18BXETi07dgHbWWGaEl7AKMZKxHq9XOeDK2OicyheGxDWi7T3FD7Yzm18QqrMm0H+1f
         /i19odcr2Kprm9YOc2Pc7yiMZ7cuCw+RZ3BvIHbBCvYE5yE0gx/1/Q3u3jKxNWrcjNoS
         F9L/TvFW0Q4gDiDOfPEkVo3qXOFr7WuoLPSbxVvfgI3LqCwQ+WDZa4L/tLL+T59i2Lyl
         GuMm3OzT+WIJQjhrDa+irwaVyxKp47rsAkJbuKWpR5pR0e1FTXmv/Pkz5HKnQOdoOP/Z
         gcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849813; x=1797454613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=JDf/jTauuTBWHat8opZur36neG46v6rWS2x2Aevy6kmXeT3UZv7eHbEdQcfIkyTZVs
         lJ1sdjMVEHixv40MT0ZDucP7R1NDW7o3hH6L5eKxqOCptV7lZpWNFT57dA6VPEkWjPvL
         oeAnXdU1h+dcULjAVxh9kNGtf1pDmxo+O6hEmaRvBPBtxU3K754aEbMkN/NO20xHrUzc
         h+MQqUyQUoO60pt0j3DUjlsnx77hQok7F/ZgSC/Fy2ZKVWfVsXPNKUYhq3gGGBd0MWsH
         gMCbvjmCmISOPO7eZB9mRPtsas3sncsx7kqgoMBB0D9qeahplWKcDfoS34QKWMUKjYeo
         GvSg==
X-Forwarded-Encrypted: i=1; AL+hErGhTQFH8IjwRLMyDIGCkhKUHZ/dKU0Cz0OiAFIj6/nuUiXSWbuKR0YJusERM0L6E1E6xrtsc7BwY330Cb+/Uk46voM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs9e/9JrKCbSKhEQ4nn8QR1mgRUshY1ZmtmNBpAJ7M8kOlLoEV
	5MpUBCe4y0edggFNe7f0v1TYXikgxpYHP40Y50beTvkGLb3n6GV+x2ISdoki+u4R1vu2S3tYRX4
	zMM90/nvHuyxzhsfjQZiZnhvTEYOrE0N9S9L8H+M=
X-Gm-Gg: AZFdTZfg7UZWby2rINlDhwsg10Fb50ak4aQULruMOkus3P5x5dn2f+QhnKWFjnovcp2
	SxK1vz0DRPuDXbXCJINFSKlBPlcRRzCw5QgMXWmXZq3l3ay4AxfDMSdRGvm+IPPmF12yLVb9Nrv
	J6aeuTNNKuw9SoskjbUZsPNUOxapvSAFeaW7jhzH4PReP3dm9BuyIF51+AlX7MD1hBH6MZiFvkh
	MmQBivRQnQEsar0wJv/EKafo8jgIiYb+KyLi7rT1wxsdjVOPhXDZM25Beb6kEaFsnQKl74+gN2z
	b64AGkrde6yC4n+HbVLRMR3znTTK5u1cQFGdEwheP9f97i11ShVdFZMT+xqQ1gC366qn2A9Re3I
	V1v+KUIf0I8ixPXVPOaZaHCrHoxI65xOir6ea5WBZgXfwllLvR2ewr/Ci0b89BZoqP4LsAuI2kG
	X4nlywgX0axU7myQPOewg6ohNQolTbNUz3gmaI2CSKIM3Qd6XuTh0zWOTZRMuMPDRMJL0f53k18
	KzYunDUM1UtZ3YST9+hQEHz4QM/v9p36ZmYK8DU23wjUWqbNj5aLGYXC2cM0ZT0McbXSz7UB04=
X-Received: by 2002:a05:6000:4b06:b0:4b7:75cf:37fc with SMTP id
 ffacd0b85a97d-4e047fedb77mr7690642f8f.52.1796849812470; Wed, 09 Dec 2026
 12:56:52 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w> <20261209183228.1312235-1-liam@infradead.org>
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
From: John Stultz <jstultz@google.com>
Date: Wed, 9 Dec 2026 12:56:40 -0800
X-Gm-Features: Aa3M54qQSDL843Tl_WeqcR2vmInQQ3twCF1P94l5iJdM2U9sVP8VZAR3Lkmoxgs
Message-ID: <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
>
> The volatile ranges RFC [1] wants a cache to be able to give buffers up
> to reclaim and take them back before use.  The replies pointed to
> MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> MADV_FREE today is to write to every page.
>
> This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed

Very cool!

> yet.  It marks the folios dirty, which reclaim already checks, so there
> is no vma flag, no vma split or merge, no TLB flush and no change to
> reclaim.  Pages that are already gone can be found with userfaultfd
> missing faults.

So, my involvement with volatile ranges was about a decade ago, and
the userfaultd work was just landing back then, so forgive some of my
ignorance!

I suspect it might be worth adding some extra explanation here on
expected usage with userfaultd, since a source of contention with the
old volatile range series was around the different semantic modes it
might provide so that userland could know if it needed to re-generate
data.

Initially it was just a binary return value when the range was marked
non-volatile (UNFREE here) if the entirety of the range was in-tact or
not. So applications knew if they needed to re-fill the buffer before
they used it - lets call this the "simple" method..

Then folks proposed an optional "lazy" method where you didn't
necessarily need to mark a volatile marked range as  non-volatile, you
just used the range and we'd hit the task with SIGBUS if it traversed
a discarded page. From there in the signal handler the application
could mark the range non-volatile (which still would return that pages
were discarded) and re-fill.  This method seemed very useful, but also
was also pretty complex to explain and seemed to give reviewers the
most pause.

It looks with this series, working with userfaultd would require the
common usage be closer to the second lazy method, as (if I'm reading
it right) the UNFREE doesn't seem to return any detail as if a page in
the range was discarded.

This may be a little more complex for applications to utilize. As it
seems to require them to always have an async design around the task
being stopped on a fault (potentially even after UNFREE was called)
and having the userfautltd thread to id the buffer and do the re-fill
(or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).

So I wonder if it might still be useful to have some return value from
MADV_UNFREE to signal pages had been discarded?

That might widen its use for folks who are more comfortable with the
"simple" method managing things on a per-buffer basis rather than the
more complex page granular "lazy" method.

Though, I may be just reading this wrong, so apologies for jumping in
with a very out-dated and foggy memory!  Either way, I'm excited to
see efforts on this sort of feature continue and very happy to see
others make progress where I couldn't.

thanks
-john
