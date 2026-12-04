Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397117;
	b=xm1M1nRhnnPNl/BdtQkRL61IpJAsG7lQqLGCHxLb/qAzShr3Jn9n4tRQgkCk1Lh1lFmq
	 dMumk6cqBDT2auitUHhDG5BcNF+nKluRPJuY0qez+9LGALJKUNOsutcth+sosHDaJWUDM
	 CAvEs6ifsNGvuZQ19rdHbNlpESa6DjK22VAI8KErEeHjZziuE6hN1kE4ZPwHLQMQd3H8q
	 XZ2mx6M4Rclcn42Nd+Vg+ihQ4NaWB3T8F0e9w4tJGGMtvwmt/ica/4D6IUa6kWdBRc6RO
	 J6zuVrDT5A2FDlSUgLHOxTH8RnuuLroBftfvU2GB3UVhc3MPK22S/vCr6xSm00LdyOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397117;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=10Ym/KVWieBysucXYZgqtcvLOMXfgsEVeb119lRjGuc=;
	b=tAl1T+aR8LfUm9d0/u36HkhmGqbt1GCHqNUvN7JiCjDW0rJC1MLWYxrIRArXsjD1m+5a
	 p9ky4cRYpg6i3U3fPjgAZEzBUG3NoUmQsWEBrzb65mMcQ7F7xDVKP5o+icoplPYlFn/31
	 8kEZ0RE1M9EjVJILoRkdRcF3CF6Or7QSDdwAc63M2YylJ/v7ymyz/Uji/zCEaFTA6vR3b
	 JMnatFPSVgTuOtEh3jiEG5rc5SMejeoTvMhBSxH+dO3Ri6Y71lZO479Jips0enW/OBSR7
	 z5vcR2D8dcUoNCktkhjGwQh3pK2egd20BAiAQ04+7TijwSDnzV1tJZlNv6tx+ffU1+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fx1O61FX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06085606A332;
	Fri,  4 Dec 2026 15:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fx1O61FX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FE441F00933;
	Fri,  4 Dec 2026 15:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397116;
	bh=10Ym/KVWieBysucXYZgqtcvLOMXfgsEVeb119lRjGuc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Fx1O61FXAfzOL1Ghhi/usdVNVdWwaZOD66qGATodgHai3pukrXdSnhyxDzXCtcnXf
	 Yjjju9W73p84aMwNpCSjNmHp785Cl9Dy6ecfssltwq73TnYuP0oIQjbMGgaRQhd+hn
	 l3LjhuSu7XIy/SzAJCN2eQ8M4wrJh/nhvl3nV/YMB7Jx7Stxi/bq+Vw0W2qNSIyHQg
	 bDbbKILOOAgPhjJ4Yb+YlOi5fIJDADpBePGo6dVAFjCeF3h2Ogl4W45E/kV7UbPiyu
	 DBNIQwgZ9d6AI9k2/bmqfjZgX9U4y0cWeWNoiXMbsV+8wvnYxkbyFlX2r57tzgpTMb
	 A4ZmUNUXnSbyQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id A0638780043;
	Fri,  4 Dec 2026 10:11:55 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:11:55 -0500
X-ME-Sender: <xms:O9gSa9o5I_XNTLcvrWDWFt57aAQ3XhSo98dQjPBBIG_6GY_hPGZNew>
    <xme:O9gSa6dRgELLA1JgXt7fmb4668oJaohP4eA2DagZZk5CIKwvc1WQc_Z1bcCR4EgCc
    _zAq1aOxZk_2DX0wIPAmIeXZ3rBPeulAq1Tvkn94F1d1TO5CKZraOA2>
X-ME-Proxy-Cause: dmFkZTEiK8ldRt4o8xkfxokI+UIGxOnwmoQ6Rr8I+BSnkAlmry4xy3kEwrL/mLXsIsGDdF
    Is+zyIaiZ52MAzZaRJGzpRZ9eDok/zMzwamqQiaqJzfIpxmEWHcZrpIr7vkmU8ycAHZWNb
    2I5TqsfvrzUdVMwhmVcxJ1aVdmqvtSEOaZl8DvYcdnkL2sP5mgOUZNC+Ny6yvDC1jDzzWJ
    tgSBjtAU4tHA983/GBMhh1mkJxGLrocpe6qcD831CHr/2QtCZ4ZIEML4fGU31ZZvwW6jm0
    mSJRybl0bzpheEgClhYQJgmd327ZDaYwMs5qrnpn8glHaCtNH9QPkShyg3mUDKLpQUS9NP
    wsFMbDJwdeARHnc8UiFJS/GaNsaRbw5PIokFQ1wdJSou6r/ndJe4pnUco7QlRsjXtZ9pMI
    JvmiSi4j3xiZ+GpJRVGT5m1Xq2lIvE/PnEPx5B4bEiFsN61Sz5Pe42kKyeksqcQoKClvxQ
    mbcwrMs0CsDJwmDFjCLUda0HMi5ozJLGLDfRow5aTN/gDtZERsFvOVg4ObX2qNfeNOxIq+
    xG6eDUQmOCup+bDbW8wVHXNffzGjuClFXPiqqx1A2eqVih9EAsjXH7p63kex02HnqRFGCH
    BH9PUxVeAuQ7eeVpwINcgxQUmssojCdWhrZ49Q4HlWaCJ3vPB8RH1/kSfR5g
X-ME-Proxy: <xmx:O9gSa-Rx5J-dJNVzlTIUTSqNpJ_NVzOZ_NPio_BewbdV0tcSW5ZBUQ>
    <xmx:O9gSa63sIsmKjGuG-KhpMUQt89FSn0SE38ess53_oUf2lIZkSGNfxg>
    <xmx:O9gSazhVyENcXecxAdzJj9sprH2KnLYZFqGlFt5yJAf3OZQ_UtQQ-g>
    <xmx:O9gSawZNi8L5M5NhanlZnZ62FmUzQ5l-RGPIPaB8aPon37QCh8iwJg>
    <xmx:O9gSa0M9xbDlhN96768jV6ePAWLVTY5tVsNYT_QNISX_k9j_TPZkJpeN>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 4C15BF60088; Fri,  4 Dec 2026 10:11:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A_SAWFsGwxXw
Date: Fri, 04 Dec 2026 10:11:35 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Jiri Olsa" <olsajiri@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, song@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, yonghong.song@linux.dev, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, rostedt@goodmis.org, mhiramat@kernel.org,
 mathieu.desnoyers@efficios.com, mjambigi@linux.ibm.com, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <1796389320.2.31741.0@kernel.org>
In-Reply-To: <axKQe6swZjR5d65A@krava>
References: <20261203202617.31741-1-mason@kernel.org>
 <20261203202617.31741-3-mason@kernel.org> <axKQe6swZjR5d65A@krava>
Subject: Re: [PATCH bpf 2/2] bpf: Reject kprobe_multi links on coming modules
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, 4 Dec 2026 11:05:47 +0100, Jiri Olsa wrote:
> On Thu, Dec 03, 2026 at 03:26:17PM -0500, Chris Mason wrote:
>> bpf_kprobe_multi_link_release() hits a use-after-free on struct module
>> if a probed module fails to load.
>>
>> get_modules_for_addrs() pins each probed module with try_module_get(),
>> which also succeeds in MODULE_STATE_COMING. But the error paths of
>> load_module() and do_init_module() free the module without checking
>> refcnt:
[ ... ]
>> The fix used here is to pin a module only once it is live, as
>> btf_try_get_module() does.
>
> I wonder this is a problem in other places as well, like in
> trace_event_try_get_ref and possibly other places

Yeah, trace_event_try_get_ref() has the same bug, and perf events, triggers,
function probes and eprobes all use it.  I had scanned my pending queue
just for bpf, and this one missed the cut.  Thanks for flagging:

  https://lore.kernel.org/all/20261204130200.15208-1-mason@kernel.org/

From the code, it looks like register_kprobe(), validate_probe_symbol() and
trace_fprobe_create_internal() have similar issues.  They drop their
reference before they return, and Mahanta's patch handles things:

  https://lore.kernel.org/all/20261204104104.1711861-1-mjambigi@linux.ibm.com/

-chris
