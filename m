Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047952;
	b=ND5b+s+akvzkuagTPH2eelapCB0RRD7SdWDKrnXtcAIDaLBQeSTCUQY2+RaANOkZiB8r
	 1jnmnl4RVzOjOJUKl1JFIRgJf0XNNS/b0FxaqfSZvOur40XsCxI5Jfj57EOj3g1qTNVu/
	 wANffv7rmUFCNmwys24IFCIDG04rp2baju31HMvlpBnLYtqxwYcMtN1mLRTCCEBYWpWkj
	 EPQU7BfgW3pYb/7SEkLhYXR5zeLwgM9Fb0aEXOh+JCZHVsMrqCtYUXsQd2vm38+hy5EPo
	 2euGzH/TR2T2CzaCg0L/E51W2Qrxe4waHjWT1E4N03H44GJEwDAOdNX8GeNvhGMMUmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047952;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MoJ4MNRMzrNID2bK5pKPhy50UIXjZJ/NDVG0lG4yOPY=;
	b=QKjT/T/jpRvVUJhE25dgnUFX4XCakGYxzS7lVa3ojbh55RCyDgP/HtL6o8ECZ3QLezKA
	 rWJk46ZWAo1/QlT5lnJ8RNzufFyIpLhmv2XaGHrZ0AE70F3v0VZ44fL/QXSEfRFcHs/a2
	 oWf7D6N6zdOUdanUIusjT7Us0i/d09QhQi4JKjziVZ7OPNOOixOJKH0O3MaZzMMnrV04n
	 SZtHfJ82hirBdNKpVPkimCGPenWajHSJG/rrPZk+hXL5WkhO6RHGCAQyIyq9nfgB5KDJ5
	 UF2haMC3SYxRMoTM7clp1tGLHCuSFBU8oLA2csC5M5czAksTlrbA20kNRHUA31mptbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRrX+oh4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B2F606A33D;
	Mon, 30 Nov 2026 14:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRrX+oh4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234BC1F00897;
	Mon, 30 Nov 2026 14:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047951;
	bh=MoJ4MNRMzrNID2bK5pKPhy50UIXjZJ/NDVG0lG4yOPY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iRrX+oh4k0CfUiHRTxUSTz39qOZATr8KvisaZt3ABJlofQIlTCAsogykRqcq+xfMI
	 dBfH73AI4b96MygBTH9L1Mnk7PcF90/+9mg57W0pP2HGOLChp8cJpgXzRpt3A63kEo
	 OXz5VoLKb1aFlxJPlJ6efMS0CLpldDImQVDaPgKk2IyHZl39hSKs6KJwOW7ImgEiaM
	 YUou9eo6Kt0fSv7nX9BHIidEb+ZQv5R7bZ6dRR/4/k5pBOaeck8afWEcSIPCAoYTjz
	 SMz3EfZr+wU52rEIt+bhRSHNPyAqMucBwNIZqp430GiYowacM1P70cGFGa78SpeGil
	 WRqtpf8Cy0MBA==
Date: Mon, 30 Nov 2026 15:12:24 +0100
From: Benjamin Tissoires <bentiss@kernel.org>
To: Jiri Kosina <jikos@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Mark Brown <broonie@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jingyuan Liang <jingyliang@chromium.org>
Cc: linux-input@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, hbarnor@chromium.org, tfiga@chromium.org, fqwqf@fqwqf.xyz, 
	daleyo@gmail.com, Jarrett Schultz <jaschultz@microsoft.com>, 
	Dmitry Antipov <dmanti@microsoft.com>, Angela Czubak <acz@semihalf.com>
Subject: Re: [PATCH v7 00/11] Add spi-hid transport driver
Message-ID: <aw2D9rP-d63n4PcK@beelink>
References: <20261024-send-upstream-v7-0-abad13174b43@chromium.org>
 <179603667800.328104.9375209355503748002.b4-ty@b4>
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
In-Reply-To: <179603667800.328104.9375209355503748002.b4-ty@b4>

On Nov 30 2026, Benjamin Tissoires wrote:
> On Sat, 24 Oct 2026 00:51:34 +0000, Jingyuan Liang wrote:
> > Add spi-hid transport driver
> > 
> > This series picks up the spi-hid driver work originally started by
> > Microsoft. The patch breakdown has been modified and the implementation
> > has been refactored to address upstream feedback and testing issues. We
> > are submitting this as a new series while keeping the original sign-off
> > chain to reflect the history.
> > 
> > [...]
> 
> Applied to https://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git (for-7.5/spi-hid), thanks!

I've temporarily dropped the series from for-next. We are missing SoB
from Jarrett in patches 1, 2, and 9.

Cheers,
Benjamin

> 
> [01/11] Documentation: Correction in HID output_report callback description.
>         https://git.kernel.org/hid/hid/c/13e66e46f131
> [02/11] HID: Add BUS_SPI support and define HID_SPI_DEVICE macro
>         https://git.kernel.org/hid/hid/c/5650fa1193f2
> [03/11] HID: spi-hid: add transport driver skeleton for HID over SPI bus
>         https://git.kernel.org/hid/hid/c/228adae75caa
> [04/11] HID: spi-hid: add spi-hid driver HID layer
>         https://git.kernel.org/hid/hid/c/198270c33dc0
> [05/11] HID: spi-hid: add HID SPI protocol implementation
>         https://git.kernel.org/hid/hid/c/bfa737d083ac
> [06/11] HID: spi-hid: add spi_hid traces
>         https://git.kernel.org/hid/hid/c/10e0ca21496a
> [07/11] HID: spi-hid: add ACPI support for HID over SPI
>         https://git.kernel.org/hid/hid/c/53a73eb282b9
> [08/11] dt-bindings: input: Document hid-over-spi DT schema
>         https://git.kernel.org/hid/hid/c/373cb0928cbe
> [09/11] HID: spi-hid: add device tree support for HID over SPI
>         https://git.kernel.org/hid/hid/c/2fd9dcb0aeb8
> [10/11] HID: spi-hid: add power management implementation
>         https://git.kernel.org/hid/hid/c/547efcd26b57
> [11/11] HID: spi-hid: add panel follower support
>         https://git.kernel.org/hid/hid/c/b0515d0016cb
> 
> Cheers,
> -- 
> Benjamin Tissoires <bentiss@kernel.org>
> 
> 
