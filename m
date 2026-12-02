Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183370;
	b=ZjmlOyuricugt1R7ifMt/c5gXePAPfCITfRofLgeLJhkyYDw9N1agwtY3wzF87WhIFYX
	 7F+RKRXXMwEGjkn4kIrgP0YkyYhgG0/EYxYek+3wy0tuxyWSN/opjjZPq4enL6EkuUGy+
	 UcT5ANkEJp3iKotkf95g+om2hRBOCzUTTBxEz1a8fUF6TM4AFYunF0kV0Wt4QsKer+ECh
	 CbPEVi+ryao/f/7YgSYQroLU0h1UlRqRYIqZC18rtcdhksoDwiKRnxKMd6jGNKF1lScor
	 RJUlCz9khOVoUi7CoridH/dG8w3RcCx1FnGRwIvWhZF/AGANi9zs9QM+KBr2WEANlJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	b=F2BU6IfTs5gutIHNWNOEasQVCJR9/QuwRb4tSil4RRGC/M3yxkK37ODOG60SZ/lTpYOu
	 9hcB2qTLrGD+VzjPYGKcd4TpIZT/m3Vb5X9tqHyEYrrUfVwIM3DxFIyIQgRblm0I4eoik
	 2HfOQWGCHixWvu5vqjwAuR6WTLNuP5sKP01lDrkAu+4KugY66iGiD1EF3weDZBZpdGfpD
	 QtmAKVSc0p2zOAvV8f7gUDwUKuEh/4hRBwbpfd3ekJzMeWkGs3FOh5F9sZxXGbTEy290d
	 VUMFCucrXai6J4sWtz6xi2SORnxPn9yhDLDEYvBxIuej1i4e/ZD6Fx7u1OVlWvtS4YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3B1606A322
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5113205a91.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=j3cM2EMlLSJOY8LRuAQAD8Rh9cQo2AMcgDLBYS6I5bwAswTCBhN7p5RpqjD6Qs+ldE
         R6StnmTpI1uq16qBq2cEAT+XsYNH6NlL9Bkddf5/YhApZA6Lzauor3UuoHah+D/tETqb
         oamwhb028mwOS2kz8T24AaEe1bnZEkQAzRvFMT3FOW/UK7MexD5FWJxIvsF9OxFdsc/h
         mCaiKTtB/F77enA209nvC7/sxCT3KERalfocGpsHOeJqOo/Z52TD+NZ++xbOLAjs51bU
         69nQZ4ADH5dHQuE52M3D/YE+IjJWcnDIWT8ZzESBRSk4Qjp+wdZ4BxWOtjYdu6b4mCn3
         cYww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=2YehkVhk0HLEOFZaUUFfrvsbNkNfHRCXfqq61op2Yl4=;
        b=C5lgYOHYn63fUDsygDHK9hXfLfesQu4E+KwBCH2+CKIbE/T4qjDZX7fuHWoTH7gnEn
         GqUw1DnvMnaDZ8f+Do3xx6M4FJpcTIGClXowVyywXyDTv60z4FpU7FHTFBJ8hTYKVNDA
         RTR3tXvSLZChdvkXArtP4M4pjvMrCtElY0S+gnvC0pvOItxVqS4Ta20ZYMgGpildH8gr
         YZDp3dh3tYitRbQ874axhJhrMAthHarylkPrbmpxWRIWK//Te+7oqMiQ8PCtfX2+VrYx
         fhu14Hj09a4VlINNl0oBD7Pf9/vAlJ4ti+2DAg8ADblRIvJRMtah1VtxG0ArVwEIwLvT
         Vg1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Kbti9Ie1utI7+hkLwTmrtVdTNwjYnznrPdTe669C01pYyyvJwoZldN1C+1D+vn4dOo
         5TKl/DEAK7Z9Y8YRG3nDInD7ZJKhZhAaPy/5bN8tCSNW3gAHlL9NLbHfNykY2qbK1yiM
         kuOXo+VE7T3t1o+mkaGY3zyBKefP8/C6IixI8UsrF4UFE1+DOgKLIqGgugRI7RsRflHS
         XCcefFeTop80zuJ7K6nep3r8ek4APAY9QN8A2YUwQno/xWb9ggx6C0M4aXPJc9NLQORs
         PxY1JX24wJwblaGO42nSedFr8pH9ygd0rmvBqat86A0gtW4RLfpzOsyvhM4UaD1q+K6P
         Ob+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Ufi1H9HYltZyL9H9gF5/qNWJZOq5tEq/Ij8SwlfCjdqtg0SrikIMTUV5SVrrNajHUw
         qhYDRcJqkPOs9LY5r7Yj+BLXNXUJilKFaA94tct39pP3yNYJve11E2qXsazFESschiaC
         uxjcWI/jKxWf4Z5V2OMQbw5KvmUeokETEkhyIJza6POc4FvBIyOJYcKE+Le39TlV6cM0
         BrLc7tLABwJO62uPRMR14svQLi8dVdJU1jCQAJEcYQWq2Rmn2ctvlamA5v/Jk8QNkNIR
         /sp24A6UxtPFWnebwd2dx8NFoBJ1k3Q89WvLUVrWXEu/ggd9WyCC9M49ZvDS4pT4KZyD
         QppA==
X-Forwarded-Encrypted: i=1; AL+hErFagPZ0w5Kgj/FF9zCTo85kPmweWNrZvFiR/e5XwfQgm1UGZs9nFfqV0AthzU+m4aoC5ckOqYs5k5AN8frUI9eMKyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nTdGJ/Ddn0mIEN/XUlxYtbwlTKReqfeVSJnoqP1vacKQB+KSH
	1/kP3GaG9LyDnpqU9s/Kwcu4R9aXUroMOPabiRNXncnXqj6QHREa7D/tCP8uPtFsXllDFt5nIlm
	j9PVcrFgZBSnSlrrmgM69bULneGXFbtJuksJOPz95
X-Gm-Gg: AZFdTZeURqiqR0EDdFT1EmQG0Z79oEaDzUR/bLEHq1YlmTlR7uOnVi/P6678FOb7PcH
	t2LGBeBvdyO6rsSzqruqZ+NCpWfA1w37c9dgce7ylFwJJTg8sm871rU0ZKVGDuHE6FpeobVioPh
	RJYD07J+k4qSArkuNjLHKsNspyowFo6LtHf3cVO1ws1nh5HrQfLhbKNG3DIpAhpMWhURwUTuaol
	ME3yYB16SylmkKVCFHJR9XZfsubgc6c4aapC1gzd8zmMxs+iaZAJ6COWCJ4iwcoiNSGvX7+IwaY
	2FRSeVoXAL9UQNpntbwfa4Nbm4OY/QAPt7IztO65JZZAHHLFW5b7gEej4tKFzsLr/ZJniC0QN5j
	5BBH3vp/rp9CJtjc7OygQQY0WzwAo14XajHm/sytvBvEUqwXmUB6eRKsHRCSIy6+hsN+M
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com
