Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100057;
	b=YFeQ4f7Wg2rjt/wVGitEgVuQUiVXwMLC0gO4qZAe8JiXXZc/Wfv3dD4Pdh3VrQ/Rx9fQ
	 ERgjI0GY+zV42A0m3oaVWjtJJHtCmpmi1KPmzqKvnQkSpAdeMihnYB8bwb1ApjI0UlOTF
	 aTn3eWNgDhO1XUpb5d7fuKpCCzOyYqbU/r9B9AU8Vfa1oZThSmaIcKbgN3KWlDYHSeOgz
	 QDk89x0HVkMOFcAabmxwWdqfrZSepEJfRZ2qrj95gcgCo2R7UinUFk7fxxL3RPVJslHz5
	 I+OHfH0XfOGeqBfhJkCKNwBSbDLl73ZQBsMqboZukG68jwGrNX9Ks/A7kwUvrorTdkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100057;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=j4Ymrc6GQoPVPvd392UNRGCDjSB8juIDJPxJLWSqKIw=;
	b=Ia9rbySipFx73MaQlPXaxf/rwx8RJase3As35VGBo4NqXAliIikf6gF3+VW495BR2QIi
	 NlO2ZPXL1GAo8Wu4lnDz1D59SpvPeBIereQjPIITPc3wv2Yzu14G+rXDYaJKjOE4L00EP
	 w0YArDFXyS8AoTw0A15COX3lwVoQiBgHidP2DZ+VSx1v2qFFE6XNnj4f7xpRf/tyBOkir
	 tKjWmiGZmM9DNZ/pzlHxkGb18KVaaA7AruEhjpTH/DazwdRTMg58/ZyMQVMg6Yo5wE/0O
	 1xK9OwJPuHLCxexr1LLYWCVrjlRnKaVWIofw1X8n5gloRDYR++ug+xTXxl2AuNRyU0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozSNlCup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46566606A32E
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozSNlCup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE261F008A0
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100056;
	bh=j4Ymrc6GQoPVPvd392UNRGCDjSB8juIDJPxJLWSqKIw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ozSNlCup7xqn/FphvtzY28jKnEdfQXB87aHvw1FrFPrAmLfSN/t0qq6EE6toq+Rue
	 7Wa7Vf56RLH0+WQZhM04VQhhwjhGYhSYJ2nfn7TeNE6z61GemVkaB2kGPX2/GtWUwp
	 rXSDDkXvk5v0+b2KVryru2b/8mhnJ2vAwOSzPN6e+nZ9eVTrkj2Guc3+QclsT7gUay
	 NcnWe9/nja3/YtEeTq9AhJmkbMGHQqkJuPxXVThgmxCVb9K2YyfQMFR6EgAA8+F6ZO
	 V6EjwNxdTEMzpBxCdaX0f7ZUVOCqqEowBPtQkPiMZDbrnL36/Wm+EyOALlQm1lBSqc
	 Eb3dlAq/yqCLA==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94961b68685so914338485a.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:40:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEku70hQCFV+d9N7G1ILVqqBGw5TUVH4QhYylfDbzUTj1q6gmbq1z0c6G6mCumfRwttZU8I/41IdO+kPLfgeG33zTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RVpM9UpnXEQCVwAIxu5Jr+a84bIY3AGWuXFcBgzSgmglW48i2
	GF+NHgW1kFB5+slHLKOz5eQ6L4B2AnXSAvLfopfmKZRoiIa5th/Xb3qDO3m6DrHrHSIHa39IfCv
	/WpyCsPyShJG2GZRW2G/hzivrgsqgKuQ=
X-Received: by 2002:a05:620a:3914:b0:949:673f:72c1 with SMTP id
 af79cd13be357-949bac9c6e7mr5272357385a.83.1796100055644; Mon, 30 Nov 2026
 20:40:55 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023011049.1164625-1-song@kernel.org> <20261023011049.1164625-8-song@kernel.org>
 <20261023093256.20d3e300@gandalf.local.home> <CAPhsuW78w86tV3gwRWQMOdWUK7Rcc8dSsp==XypKdB5BMP6QiQ@mail.gmail.com>
 <20261028210844.105c431f@fedora> <CAPhsuW54Tco1Y_khWHeomq_ZTxvDoHFuX77w9cqojuXCrhGKWg@mail.gmail.com>
 <20261029134721.66bb584c@gandalf.local.home> <CAPhsuW5t2OqERqVm5LDCGDjae17LNpijqRgB3mbi8Mmv41P2RQ@mail.gmail.com>
 <20261116103450.4575d61b@gandalf.local.home> <CAPhsuW6p79QFdHUg6RBprTbOVPuhFmd9mNrQqFBJuadMX-bKzQ@mail.gmail.com>
 <20261130131001.4ad016a9@gandalf.local.home> <20261130131151.1f2bbae6@gandalf.local.home>
In-Reply-To: <20261130131151.1f2bbae6@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 30 Nov 2026 20:40:43 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6qqFgkeneda8iXpZV_rzb8TtSXLnxYs+9kkq9rkcv3eQ@mail.gmail.com>
X-Gm-Features: Aa3M54pHl_SobexxO6dLT57axgTySDxw8Zrikr8g7F6C6hmGq-EzhZsDSTUWA98
Message-ID: <CAPhsuW6qqFgkeneda8iXpZV_rzb8TtSXLnxYs+9kkq9rkcv3eQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/16] tracepoint: Mark __do_trace_##name() notrace
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steven,

On Mon, Nov 30, 2026 at 11:12=E2=80=AFAM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 30 Nov 2026 13:10:01 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > Ah, I never updated Patchwork to delegate these patches to me and was s=
till
> > thinking they were going through the BPF tree.
> >
> > I'll pull them into a separate branch and start testing them.
>
> They no longer apply to mainline. Can you send another version and rebase
> on either rc4 or rc5?

Please find v3 here:

https://lore.kernel.org/lkml/20261201042201.3199928-1-song@kernel.org/

It includes a few more notrace annotations.

Thanks,
Song
