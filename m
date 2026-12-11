Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959378;
	b=a+gDRhHmP9i8KdhPt9C6DRUgYkK9CXhJO/iT0JYymUwUyB1t1ZHqHIlCYeBcFz4y5BgZ
	 hY13hrnrhvoUWXNmD6vNS6kVw6kuwKjkLb1YIRyAwDSVFSsw5hGw8UFsmgTA93EmJ7HEN
	 fcTbAbIz7zjR8DWSYwUhS3pBk9vRApQk3yrX7aL4qpm2E2nwhROdGodhg/8L6wG/wEOLw
	 oRWFvszTgmHW4tNM7KQ4bH5D8KdcPcVDffv+s8aBn/J32p4jE5bNs/QkcLr0u33GlqjYI
	 NLCnMyqSnfdbhuUlUUevt7NeYpbZ5nnO7IUXayAhiPpCj1xJ+LNQyIU/Ud0NqGn7WXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yr+YKho6T9YBmfs8kSe4pJ2IsJyT8b18KnHjXcUZrbc=;
	b=s5Le7vp3jrE3N6hPYoVpIpJayVChnHLLm+1A4bqLOTqjqx22ePrTnOiwSuutLWkuuX0Z
	 PNq/z5abHswk1Wj6c+lNk0QUi+ohlH2mPslgNyPRE1QpKUqUYC3y0vjDwDa0lVjpzGkTl
	 eb1nC6RuJg2ge7GDB+xNpF/3JqTVJiby/05syozwt33LSgwa3flBOErFvbfhxJIUu3QbG
	 jry+QMW38X9uCncAjFMr9T6PDEJA9ux9pkEEyyJwpGQHcrlLum8mQLg3YK5vzE278pbfQ
	 0a0RrMly3TbC7rUiNzy0m0Vv45HwQ5FXtrP8TeXp7lf7W7ASKRCWaQ0FL+d3xZrUHGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2TIlcm+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5469606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 03:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2TIlcm+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 675A01F0092B;
	Fri, 11 Dec 2026 03:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959377;
	bh=yr+YKho6T9YBmfs8kSe4pJ2IsJyT8b18KnHjXcUZrbc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d2TIlcm+3Oa1fTWcHecz5VB2iS2+TcAZ0wr3Q0y/hCIVLLxL9DBZIZM6aczJ10glG
	 qXVInno1vYR1+QCPDZdyREyBbYjB3HYE8pJtGYcMlKGqqt6SylfZOjA0xFQ2cx41i7
	 Wr+DpqKqKqy/jL96HrhfGVJfKV8mmpRbv/+KtMAtnKUWSZaZz6NfUd8DwXjroPGvNT
	 h7HJm3QFGmI9z8KmjThJLMzIjlmYOuTDL8ai6Iejv83ZeuQh8IB2i7KsFeemoZmeTb
	 CNGOkR5Nd271ClnXN5inHDuFZ21XB1ABoxThLKhwnt4IonYSY8efbkdLW9eOg9kGA/
	 Rd8zgDAXY74Bg==
Message-ID: <sashiko-outbox-262476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: dwc: Fix extraneous '\n' in dev_info() message
Reply-To: sashiko-reviews@lists.linux.dev
To: "Radu Rendec" <radu@rendec.net>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210-dw_pcie-msg-v1-1-7022489631ad@rendec.net>
References: <20261210-dw_pcie-msg-v1-1-7022489631ad@rendec.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:22:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: dwc: missing Fixes trailer for dev_info() newline fix
--

commit ed11935bb4af5537243f9a203a881364af2e5ab0
Author: Radu Rendec <radu@rendec.net>

> PCI: dwc: Fix extraneous '\n' in dev_info() message
>
> One of the dev_info() messages related to fixups has an extraneous '\n'
> in the middle, which makes it look ugly/confusing in the kernel log. It
> is also inconsistent with the other messages in the same code area.
> Remove the extraneous '\n'.
>
> Signed-off-by: Radu Rendec <radu@rendec.net>

[Severity: Low]
This fixes the extraneous newline in dw_pcie_parent_bus_offset().  Should
this include:

  Fixes: 3b69e1d3815f ("PCI: dwc: Add dw_pcie_parent_bus_offset() checking =
and debug")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-dw_pcie-ms=
g-v1-1-7022489631ad@rendec.net?part=3D1
