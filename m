Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460836;
	b=uFkWIBy0bk+qRFNDoYYm5+jqqRyhgD89pijwarrdsmlWLXdQnAgWz9oznfICp7zjuQzj
	 YSsgdwsRXlKpg1VgQtG5zh66Xa8hv3oQU7EAwoP6xkENdVhTLpFTqLKVgpew9onUGiE80
	 H7RZ5eQtN3i/LGA8uE7liBxVWukFST+9QbkymTX6vpn5fX74uXxfdDhs4Zmlrx6bNde1I
	 +s0KmjSxrcALgz97VYYCdFeOossych7vwZu+7Gc8CMK/2X5AeLJ1COFEifsYtElFFg9+c
	 oUWbfaFjZ68zFiKgU9mPb33V13/TrOyLnhnWuHXkkcSa9BkgXJ9Y097kFS3JLL59hqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
	b=zZsQyU3/Ve3YJwk7YC73GHt1yjiaXksXqz0gOAbd+9keTp48OIlUpXioBK9/XrRY+eOI
	 TYnOI1kOYXIkY7HDpWg1T2pKWDLDl8gfUQN/6K7yhVyQVPVh7Ai24AR+HdeBCCjKywYbP
	 zzW4hVGenIg4rP2LdGOKMuxRCQxnGbR3eSS1eFZo8YxSwv8F+LxZUv1SJYbDcxfiqc5F8
	 NNp8Jncv6EkdXOg1pdhz7j6fZDZrBp1sQceV0nwvV0HKHIlkPCoCaU0g/hHT8/WgpLgcx
	 skv7Ujrr61KthmJJUvZ5zP2zBxce7tBoVTASJkcBalztXHzZOBtKv8ziJQhcobvdbDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSmHDLLK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB5B606A330
	for <linux-trace-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB5B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSmHDLLK
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so1127607fac.0
        for <linux-trace-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:53:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460835; cv=none;
        d=google.com; s=arc-20260327;
        b=RgRebdnpt0OhpetDeyX2vT9shpRExzBSrUAA4oKhTooL+1375kM/GlVBhE6EzZqT0G
         PUj6iMHiNJuowZjvSW5BYDLqTVd0mbh4g+/yfSEw1hC4T2KZxHHqoM/Ax7d2NNAErkiT
         bg0f+wczpD1HRInpKcmNbQMGz0zHbt6pAzUS4pETEXgyQaqWJRbQFw97agfjLF4U47Fe
         wcEHg/ZOp6tE7AfO+2zEbhjFv/2jPHKhbK52sqbUlClKUnB/WtIlFGhGT1Yv+WxZDC1X
         ptjY6tejDBI37rs+0LvyvgxSd7oL7qBLlihqxTFJVoqgtiduqzi7s4TUfqsfMqI3Pz3H
         o0yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
        fh=T+xxMl5uWduitLxt0o24go4+w5k483M0/gitSOt9jsM=;
        b=Eaip1tOjBFuiZe6Nky8PftMG2CJnCd625hsAnUzaMf5TZkNWuYMCIq9peR+HxzalDA
         LQM+EeIoGzXIearKJQLSzd4q/01s3+eLu8qLvhPk2ztpw9lW4NBiJk8WL1JvhS4xAYOL
         BM7LZOJ2jQXBWJhWFK/JFym86zMvqa8dzvlyQEJWSvf92yJoXejCYpbWZPOYX6o3g2HU
         nq0sPFDBgllL6qf2oYEz0fpYw46RGVvYXB/EC83g0BuTXPGsRAIMvrwDVPNiggHbs/99
         CQGaP5WeMJxo2CmxdEOH6WOkEHrjC1OT1VKnaMOzd2vUrJz19049BBTuQyCE/zifwBfh
         r1ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460835; x=1797065635; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
        b=NSmHDLLKNMp1ponK+o9XPbxy3+YaFoJ9IDFXxlFlcJPpItyyuFbheDWsyyQqe4vLad
         XKW6fACOCf00kG4p/1AAwyEKDVEbdjFs6boWFSDSdk89igh28Z86MrjRzcL3t5Vw4ssO
         BZ8gjsP53Z0q0sRMi013vHvP/aJR3QoX9YKKods48pJpkRWhBz+XuOx0/MXER3AszC25
         342VIemswmLqSt/HCUW3qoMVdr9NGSPG631czBQi62Uwg7NwSaSpVjShcKttuIziGNzX
         nOeDRRJzoZuYVBchyFYjSwHKIiHpkcnGOFflk7pA/eMqzrrM5z7IgyJ+qLaBk3Vs9jyS
         WsSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460835; x=1797065635;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
        b=EHt5fB6CpsUR+NOAm9I80hBNcQWgjlOGYaGCd+TDYM2QmXagbpFg/xURaISf/nrl35
         yvpZTPIRaBduwDaj4BwbVMSbtWsKiZwspbgRmwjPjnIIMbCVIEAmUxGWcmfLrQBfGGnF
         EbrhchgR7OqF7RTfYJCc9atdZagvZWbINQie4ofGqPJXOvLZyIAUqd9Kuhu7hgtzn5ZZ
         yK9KSxfMDdH8o1v9FZAwMq7hxV9wiYBccq8+WdCUvG7k0qpdHms0gZd5/zS/JmZe+03X
         2FeFj8gdaAoLWPq+Jy4GM150meJLNAld+q4SSKSzHzVi8aWr5oTlr0deXEnD3ngd+Ymp
         1s5w==
X-Forwarded-Encrypted: i=1; AL+hErEzzuYGYP7JJI9eSWABL5sQ2bApVhdzyAsNi3Fz9Q3UqG3T2ExqRL/vMZPxImTMys7JoS+7G1oL2t96diIL1n6a+cY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VUhYpylAMNvLB09RjCOQz9esXxkMCCHsEkHPYoGAMXrsm6Fov
	FD8/9TALPVFm87NWe0lcbtgGalXGhBiCBBe7RRuJRk56Ce55auZ5GIhxVqOirD7Se1laHpRFZx+
	lYb7LrdBe8T1vT7JRg7Ios8yijhBMpI0=
X-Gm-Gg: AZFdTZdorQJQGthRPFWu3k/z4uIcjMlfel4mPcRy6m1m30HgDnnvksVa0BQsLvcPehw
	+YXzPESMYE7vqKRQkJAGOfG0MsO3slHTaH6P+yhSWyrsDWgBlT5wa2TP7lshLabseOK3ujz57Zk
	STN+Iyvdv5fQJUDI82lYSC775YouwNhiNr3vJpGybC7lcEAPFN8Kb5ihKEzO8phXexsDu/k1QXJ
	HnPIrA2/uVlB4AAe7JNCn3R56S0H+KXYRuZdAmW7XkeNwUog/lpVV7m/HLIJuK7nBWDGnZ82rsq
	wWRumBuoim3D9pIqekbbq5p3ZiMsaE94VGb0E5ewOg1QQk2wfeatdGtbpaMGcIXMMi97XpPuByq
	AtqI7Xst6G81L2D6Uqzq+DWgi/CYiZKSCP/Qb9/cDityE35axLCPMeXT1BrgylwjNG2IorsPz8T
	Ngc5xTiIPTVahwyr/ZZwWjn/elf8FQFbFrpxuMPSS8406I4pc2EkU=
X-Received: by 2002:a05:6820:80f:b0:6f7:7a4a:9d6f with SMTP id
 006d021491bc7-71bf209cbcbmr4009474eaf.47.1796460834890; Sat, 05 Dec 2026
 00:53:54 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204024948.26010-1-dennylin0707@gmail.com> <c17e09734126f114317e0dcab9b94597769c7876.camel@kernel.org>
In-Reply-To: <c17e09734126f114317e0dcab9b94597769c7876.camel@kernel.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Sat, 5 Dec 2026 00:53:44 -0800
X-Gm-Features: Aa3M54pv-Aue4gj-FgRg7lIf7MknySlknJ4ngp0N034EyqvGo3Hwwz6pIFDzN6E
Message-ID: <CAGEkeHcbOrQ6bqFmgyY8NcH5z-gSPN2rnxWzcCeeQ3cz6AzCHg@mail.gmail.com>
Subject: Re: [PATCH v2] filelock: don't hand out a delegation that is being recalled
To: Jeff Layton <jlayton@kernel.org>
Cc: cel@kernel.org, alex.aring@gmail.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, jack@suse.cz, dai.ngo@oracle.com, mjguzik@gmail.com, 
	zhaogongyi@bytedance.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I'll ponder this, but for the moment I don't see a compelling reason to
> do this here.

I think it may not need to go in the common code. F_SETDELEG could get
its own lease_manager_operations, like nfsd: lm_break remembers the
inode in a bloom filter like nfsd's, and lm_open_conflict refuses a new
delegation on it for a while.

Two things I'm not sure about:

1. The filter is shared, so many recalls could make F_SETDELEG fail
   for everyone for a bit. nfsd seems to have the same problem.

2. How long to block. For now it is 5 to 10 lease break times, since
   vfs_rename() can wait on 4 delegations in turn and each holder can
   let its delegation time out and take it again, so the block has to
   outlast all 4. That's probably too long for holders that return it
   right away. Maybe only a timed-out delegation needs the long block.

I have a version of this working here. Does that sound reasonable, or
am I missing something?

Thanks,
Hungyu
