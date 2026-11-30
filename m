Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031864;
	b=3LgOtIZEpU5DUXk4BamqIcUQT3lqEbstcKse/li6r4F7MWNbEbCrhpNyqzHUDB4kkwh/
	 FzLOZdIlkrJHxcOMKG+vOcaBvsbiI6+F5EOgvC5Nb+CPcNSQ/c5nvMp2JOSAkT0YGdORy
	 2ixDWqB3qCF07gitNWb6fSX3/kRaKHwPY21pVHGxrR7XsIizAKy0x9wSjStB/T62u3bek
	 VoUvpF2jIWEdY3R6uirIVWXGRKOiC2TIGaSssP8TZAMQUFMQxlyQoT9RUWEmgLNnc7QOO
	 0qeVuAhnMZ+Ap6avOh9uizA3jT1x5GZb/vVR/Cdk/NxheUP2X5FUy/qihWAvYsHVT6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=DaMSXGUCrCmiBhhIVBgArc8c9WA8oG6AcSqL3U/noAc=;
	b=Rexsi9gEbgUpKa0bBpHWNm4Ht1ZQL2fppYoG87vnl7TBLwSrAcamTbMzb+1R6lcBl8bJ
	 NuA4f+ammeB8AJQUexNcvfGIl7HFc9eRJHHcfNNlytxH5KRF9ao0+IQYdREy6cHCQ96E9
	 fXtfzeivJdyUkQSaThVNaUWXLO31NsrEuQQH0B99T1tCqvHv+btqLbMtHUTAl5d6jDmiE
	 9PO6z16qK2boHzX33Q8d6EEKi+g3mMI+McEMclLpz4xI56sJ0Z7aod5DKYFIMkKGCZFYU
	 IGbuNJ+POBM6WU8mGd3Q/kVhszKACGBQLcOe63WxbjZ9ioId5d8wNbRgrmuKR40Kq7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXKybxZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD4B606A325;
	Mon, 30 Nov 2026 09:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXKybxZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E081F0089C;
	Mon, 30 Nov 2026 09:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031863;
	bh=DaMSXGUCrCmiBhhIVBgArc8c9WA8oG6AcSqL3U/noAc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JXKybxZK+wHUoBZWGY6TGgZO7eCCQBZSkwUHiCac6Onk+yu5YK/viRGQfHiOU1RMd
	 B+ltSz3DYtR55EQQAf+JUyCFS2MGnt/tVciHEXJ+Vcq1ZTbQAJLWD7OVbWGLbpOxUj
	 qhsrtGas3xOOIMY0v3oXBYWkXCDhhPA3s8FUT5u1QbfWGEt6MZecp24Z+X271TTpCL
	 ZcSmILcdHEXeAifyr5wcZEzrCSb+++kSWES9W4DPKUvktAu8PtDHCwDvak1/z/oraU
	 JRiyEItvWxI57hnRkcKUa8sy8xe7qLoiCzRFMDjm+4RfGSqZaaFkwli3Xj3SzKps5k
	 LZR9XXp202dKQ==
From: Thomas Gleixner <tglx@kernel.org>
To: Han / =?utf-8?B?7ZWc7IOB7JqwU2FuZ3dvbw==?= <sangwoo.han@nearthlab.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>, jim2101024@gmail.com,
 florian.fainelli@broadcom.com, lpieralisi@kernel.org,
 kwilczynski@kernel.org, mani@kernel.org, bhelgaas@google.com,
 bcm-kernel-feedback-list@broadcom.com, robh@kernel.org,
 linux-pci@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Inochi
 Amaoto <inochiama@gmail.com>
Subject: Re: [PATCH] PCI: brcmstb: Reserve only the MSI vectors that are
 handed out
In-Reply-To: <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas>
 <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13>
 <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
Date: Mon, 30 Nov 2026 10:44:19 +0100
Message-ID: <87qzg2r6vg.ffs@fw13>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, Nov 17 2026 at 11:39, Han wrote:
> Hi Thomas,
>
> Thank you for the updated patch.
>
> I will test it on the BCM2712 with the same setup as before and report
> back within November.

Gentle ping. November is almost over. :)
