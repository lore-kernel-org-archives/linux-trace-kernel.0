Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419085;
	b=cEOCWv74rjaxnupeIHBchj1KGsJSWL01upLfx5yDecAt84kqiQO4pFNioT6ubJ+ZRDPD
	 7ue7aPkeSUpIjMUvkVHkayMhAEx8ZYLQObz/CQORIa9MgUD1JJKSeV80x/edf0jiCh2tR
	 1Tn5becnlZbfKzhCG78iWHLwhD25ekvZqcHok3k9sy67E6nwM6mSYfjA+g64q8cEV48A0
	 eOXF2Za478QaJ3LlmXIB1ue2e4GW3aAwEyklxTq8Qeggfe03RcybCtUHA14ZWDdQQqcZy
	 p9G8PzuYBEwlF3AzoAUKW3fK6n2DIH2nsw2DjC6QYjQ0Pwt0/osYi4SlSE7GY3mLSmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
	b=w50lGeTipmkCmkxUuNc7esYL4Tfm8cEXcgkFZqX4rxhcRsODKpL91jGky2mJ7NIsVu5a
	 hDY0Ut7qRzd7PEgtdHUuJoBhfxd3bXe2KETiuPs5TQ+ceklSkA7rb5+ECWh4y74wgM70e
	 1+Pqu+nsZIUs3n4AACX3oakh7KODCCiJXo4RomTfu5w8PL+riNNdZEJeWprmC8Zeta9WJ
	 UAZYubCA+cGPDAky1D96P0Q+qWeH6z+VKJfum895em7qiQD9pUeaRzPUUBrI6zHniW2pI
	 Xymi25bdZSqcMTvGA8IdML8BWLu7gMQFzsIg7EL6QNftKWTge6IsLQsSru2jeyiI8nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipWNtmR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97B7606A32C
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97B7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipWNtmR4
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so8582915e9.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419083; cv=none;
        d=google.com; s=arc-20260327;
        b=TGOcY41ey6kD52XctBO+P025AqGR7fgHBe31sLUusCFd9G8kA84RFIWx511nf+Pt8x
         DU8MLHa1VS7GDvosPTirAzKpt3iC8fHM5D8I+00xxU9YneYsBXiOjLL+Q45afGNm63Mj
         wQoI+afi1Hw5Siaj7SdWzhGX34ladYSraSCD4CJ/3pHvZ4oHfZw8FYx0RxJje7zfj0VH
         XQDN/lTOWn3U21o9XAszhaqXKm6GULVuxX6j2zP7ekrGKXpwGhMo4RB5mCzGc/1gRTI/
         jOQW7k6JOImEyjNVi0uOXRTiIGydYlsvTf852kOLxc6RbZi2G9tqGJt3ee5y34BYIgJQ
         6fqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        fh=lvB9t//XqFYRBdHwNMktN5W8m7+OA38g5ftfPN4OOiI=;
        b=khhq+GhdIf4IytbGWk1U4PUHAVvwFAC3JcpdNE7mme0y6Y4UwE7BgT2iB4P3Q/1Xck
         CNqQNoTlKGc5+yx+Zs6JSpWa0AslkYOEs52zt+7K9yGoQsVkQKSyFpXJfH2XVtJuGl7e
         ascvLa05DXZjn3VONNN/2rdn7nWloJttcSvErdAJdRcDkEX7RrlfAYcmf7+uLOow+G1X
         O12esK4B0T8eVEzDpLYTwIFjw4phS0hLqPCtmAyI71FSk5PBZ2ixJUITpv5/cZKiUvu4
         q8eEFwEJAOjCg5t/lkAiGZp4o9vVEzjtLspRXdfT7OQRdsMe69h8mAQD37R5igTzpJW+
         5ScQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419083; x=1797023883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        b=ipWNtmR4jn3TAoKqwo2W+5fef+roJB/KNYwxMx4/mDRrzLKVMy1b7lhnTbLY9jO9E5
         xWUavQ56CNcIg6bOx2ji36OdaDuy2nseelJu0PgaszN+P01foWH1rhLg7PyeGMfnvser
         fjaxk1i4VOVpmd0BX2gzMZ4KiQ+niMcstMeBuqISToPfvSl6YYyaOltT+mL4jVXqUexC
         omXFn2Q7VFnpb+YbO06E5jFLWNu+PzxdkXhmra0jNJcy6o34JWTc/0ZOkgd8iTHlEPs/
         0jvoz6loGH9+Rpd7OCoCacxYGg+OfolV27Hckmm4wN+z/7IoL8TzDOh01x63tV9gkdZJ
         FV5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419083; x=1797023883;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        b=G5RMY5C2lQV09SUvNCS8ppXQ6mhinB+/g+dA7Zx0tUM4CaA3CDgPbh1cEwcLthGl3X
         PNWdkAKeas6eqSHJSInW+InnEck8E71ML+D4b71S0XrMWuVRh8I6Rbl1Rdlv4eohX3s6
         db/+HriIsPW3Kd1TkxACsurmZ0GTH0QcMMQd+ICJlMHUG3qcd1X5VSeozG5Pq2gECq7v
         N+oEElTOEZpN+VTGewt9dVNJJ0exc66ffkO0glyDbuj506iTi4q+6ua685G+NbVVfC1G
         JddqFMH1sHZ621h6tnEfmoA0MRTQoHylh8NkaSFH1inpAGCzqOat8Rvu+PPXb0mfY4eu
         8gYA==
X-Forwarded-Encrypted: i=1; AL+hErEVPsw6IzXteMVqIkhQSMUpsyyNAhZHMOegQbyyJFVNjBM//3YU3BgY+69wFvAtCbb4iykQl2WT+czRNYs8BlkTOKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uvvHMVPomOZtwd3oWWpJR3xjxvb+OwGhf5tfqaaiM908c9Ta8
	v3RcZ9MA9EoOg0Mcd820dJgKCDFYEKPp+ZI/CERagDyzAREwamcqn73VcsgpwevCSgXg9z1QWQ+
	FyfORXQhx1KbSxO0/ORUoW8ch8/nHhsc=
X-Gm-Gg: AZFdTZc+D7x7HBulOnfsmKqenh6xtRiluex6B1WrW8U7fBDHGGQOxTPKj/FnYk4v18/
	N/G4w2BAq2URX9xr/M36m2Ot0buqVl2XvNV7UGZtlLywFj32vQCH/0H+mok20BF0ob5CGNfBFa+
	gTR7aTZughwyzMuWXVf6F+EAjyh1DiO9S0grfbki0dj9JQ1YTOkyF6Pw6J7Na4VFnZX+5mF3W+L
	/y5PxS7fRh5WvxLj4fBdKq31UORqKX7xy2VGXTYF1Ycrb7j+4dQ3JzNah/JOC7VYCmfJZ6vm58b
	3wCB/wS188BJ6IluptZS2/ZQ5xEeRyRGhFdVAErqMnwhFlARvLxMz/CmVj9Hq9DFqV+cMJVAxSB
	VY4hmwkPEwUPXYxwxTyo9ys+ptrSmxFS13gQQxXXgFnUR+6uHqJ9CSl2RZWnJQR8rL3EwiA4Dqn
	g5o1CH2LesIeXxmjz9ODvWbSeZy8cInpk5qA==
X-Received: by 2002:a05:600c:4714:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bbeb850fa7mr63649945e9.6.1796419082793; Fri, 04 Dec 2026
 13:18:02 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org> <axF0VqUwSjUTIZWY@redhat.com>
In-Reply-To: <axF0VqUwSjUTIZWY@redhat.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 4 Dec 2026 14:17:51 -0700
X-Gm-Features: Aa3M54rfpDkN5MguQo_Jn-79sdCW5JjxaNu2id8WU7YZc3IHQaPUyay8GSci_sc
Message-ID: <CAEf4BzaV--9sZ5S8PsV21xX4SPf=CBktr7yimY1b4CD3LcGhWQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
To: Oleg Nesterov <oleg@redhat.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-mm@kvack.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:53=E2=80=AFAM Oleg Nesterov <oleg@redhat.com> wrot=
e:
>
> On 12/03, David Hildenbrand (Arm) wrote:
> >
> > Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> > find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer che=
ck
> > the VMA flags, assuming that a trap instruction in a VMA implies that w=
e
> > installed a breakpoint there. But we never install breakpoints into
> > some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> > trap instruction at the offset of a uprobe, executing it in such a VMA
> > will find the uprobe, and instead of delivering SIGTRAP, > we let the t=
ask
> > loop on that trap instruction forever.
>
> OK, I guess this can really happen if prepare_uprobe() wasn't called...
>
> LGTM,
>
> Acked-by: Oleg Nesterov <oleg@redhat.com>
>

LGTM as well

Acked-by: Andrii Nakryiko <andrii@kernel.org>
