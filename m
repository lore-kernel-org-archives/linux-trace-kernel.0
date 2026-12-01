Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120904;
	b=4sZcxmbiUz2R3491rrZyoYfi8/3HFE4KMNKTcZ0tBvn2MI4dfJdNJki5lSNUtm665st/
	 RPq8iDxTTKET5YKT0mB0uCLo1cdSh4TAJk43HD0VYHYtDGbKqacNO0F8wD+Mx1bINrpjd
	 e+guUwQSm5iC4fdWXT2H84C9DrpuLq5m4BtLI2e714RNFU1V+I/Oj4mSMkJtAsOhnns7K
	 WDjLc3P8jIGCUjb3gVNrpJ03KUuG8P+z/BLL+xQVzuWJsg7V9RIYoImdPg2ZObmlnqnkH
	 4wFK+385RliwMlP6aj5HB1TFfnwlBw8oDeH7oJtljPe4FAOQAnc1gdD5Gbkq4IuscOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120904;
	h=DMARC-Filter:DKIM-Signature:Content-Type:References:Content-Language:
	 In-Reply-To:User-Agent:Date:Mime-Version:X-Lms-Return-Path:Autocrypt:
	 From:Cc:Subject:Message-Id:X-Original-From:Content-Transfer-Encoding:
	 To;
	bh=9ua7FZjV8Ia5LSAp0IiWk4/ddAQCAFPClDIPineZGzQ=;
	b=rZanBYQi8yCxYIvm1LuNdbtmerke8d/LowSw+6JAafJEnjNWsiuPrZ4pFZx+3DSueTX/
	 QzbWiswaTFRGIotDAc1CwiygAR/78srKyuK1izrykl/U2tywcnIMgKEW+vyhsZeq6umPg
	 5Y6ZIBdGB2oRg0oK0yMRRm7vrKa7HxsiQPkm1E2/7v8jok5CwQV0nDzc2+Q4axVoP3wK0
	 O4OdRCFY94+SQsFtwedfbKQrjpaREzg3jpZ3MvLnzc7CxyPy/JC12mQT4GIxjJNhMSanI
	 P+ocKVxmAKTqUrWCerQrX8YAQZUuIXvvEzZdaNxqYxZMR5/GaaX/AVRk5hkcYmoSgrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Rgnr6c+R;
	arc=none smtp.remote-ip=209.127.231.111
Received: from va-2-111.ptr.blmpb.com (va-2-111.ptr.blmpb.com [209.127.231.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0E9606A699
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0E9606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Rgnr6c+R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796120897; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=9ua7FZjV8Ia5LSAp0IiWk4/ddAQCAFPClDIPineZGzQ=;
 b=Rgnr6c+RlrAs2LhpetrN7isBIquW6RHg4QAFJut8JBU6x2WpMeuv7XyNxQzgx0cJqWERWs
 4/rj1gugmIfp1DsydVZqVTSXlyxuME04rIDSHRBI3+KjfdSBOKt5Bb9zhxTCB+oAATxg+4
 sbswRiBz0H+aYFLcgIdyMq9ZEl+jNykTtP2puHEl5CEKLB2kH8YNjnmr12aIqSVRmosdj6
 +SwqgRsNCgMaqY+F+LvwnZ68DoziXRXNGqmDQzwvZeHfH+wlK4uF5BMkZqbk9hHclUaOuJ
 P1COVJZUAFC3FtLDpHQE0AV+E50TOYSlAC2Ciz1IWei9BOVXuNEdOgg4AnnzuQ==
Content-Type: text/plain; charset=UTF-8
References: <20261128124922.3900189-1-hanguidong02@gmail.com>
Content-Language: en-US
In-Reply-To: <20261128124922.3900189-1-hanguidong02@gmail.com>
User-Agent: Mozilla Thunderbird
Date: Tue, 1 Dec 2026 18:28:04 +0800
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b0ea13f+9f0c04+vger.kernel.org+wuqiang.matt@bytedance.com>
Autocrypt: addr=wuqiang.matt@bytedance.com; keydata= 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 4mCJUdEkdwCS
From: "wuqiang.matt" <wuqiang.matt@bytedance.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, 
	<linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<baijiaju1990@gmail.com>
Subject: Re: [PATCH] objpool: fix missing acquire when reading slot->last
Message-Id: <a576ab33-c2c6-4cf8-b5ad-fd99b2b9abff@bytedance.com>
X-Original-From: "wuqiang.matt" <wuqiang.matt@bytedance.com>
Content-Transfer-Encoding: quoted-printable
To: "Gui-Dong Han" <hanguidong02@gmail.com>, 
	"Masami Hiramatsu" <mhiramat@kernel.org>

Indeed, 'obj =3D READ_ONCE()' could be re-ordered before the if-branch. And
smp_load_acquire() can make sure the correct order.

Has this issue been reproduced on real hardware? If you don=E2=80=99t mind =
sharing,
what CPU/architecture is it?

Masami, please help review and include this patch into your patch set if
it's appropriate to you. Thanks.

Reviewed-by: Matt Wu <wuqiang.matt@bytedance.com>

On 2026/11/28 20:49, Gui-Dong Han wrote:
> __objpool_try_add_slot() writes slot->entries[idx] and publishes it with
> smp_store_release(&slot->last, tail + 1). __objpool_try_get_slot()
> checks slot->last with plain READ_ONCE() before loading
> slot->entries[idx].
>=20
> Because idx is derived from head rather than slot->last, there is no
> address dependency to order the entry load after the slot->last checks.
> On weakly ordered architectures, the entry load can be reordered after
> smp_load_acquire(&slot->head) but before the slot->last checks, reading
> a stale entry from the previous ring cycle:
>=20
>    // Initially: head =3D=3D last =3D=3D k, entries[idx] holds old_obj
>=20
>    CPU 0                         CPU 1
>    -----                         -----
>    // __objpool_try_add_slot()   // __objpool_try_get_slot()
>                                  head =3D smp_load_acquire(&slot->head);
>                                  // reordered before slot->last checks:
>                                  obj =3D READ_ONCE(slot->entries[idx]);
>                                    // reads old_obj
>    WRITE_ONCE(slot->entries[idx], new_obj);
>    smp_store_release(&slot->last, k + 1);
>                                  while (head !=3D READ_ONCE(slot->last))
>                                    // sees k + 1
>                                  if (READ_ONCE(slot->last) - head - 1
>                                      >=3D pool->nr_objs)
>                                    // sees k + 1
>                                  try_cmpxchg_release(&slot->head,
>                                                      &head, k + 1);
>                                  return obj;
>=20
> CPU 1 then returns old_obj while new_obj is lost.
>=20
> Use smp_load_acquire(&slot->last) in the range check to pair with
> smp_store_release(&slot->last, ...). The initial loop condition can
> remain READ_ONCE().
>=20
> Fixes: b4edb8d2d464 ("lib: objpool added: ring-array based lockless MPMC"=
)
> Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
> ---
>   include/linux/objpool.h | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/include/linux/objpool.h b/include/linux/objpool.h
> index b713a1fe7521..8350302d6e15 100644
> --- a/include/linux/objpool.h
> +++ b/include/linux/objpool.h
> @@ -144,7 +144,8 @@ static inline void *__objpool_try_get_slot(struct obj=
pool_head *pool, int cpu)
>   		 * that is equivalent to 'last - head - 1 < nr_objs' as
>   		 * 'last' and 'head' are both unsigned int32
>   		 */
> -		if (READ_ONCE(slot->last) - head - 1 >=3D pool->nr_objs) {
> +		/* pair with smp_store_release() in __objpool_try_add_slot() */
> +		if (smp_load_acquire(&slot->last) - head - 1 >=3D pool->nr_objs) {
>   			head =3D READ_ONCE(slot->head);
>   			continue;
>   		}
>=20
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
