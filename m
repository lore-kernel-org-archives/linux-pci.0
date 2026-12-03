Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295423;
	b=MKN9MvEncYLDWEQxvUaK5w8M3MJUT8eptYX7/ZrJyX8iX4Ub9w+XVYaECUyxZ+XEa8DT
	 qTR7B/hOa7MPtGaZBMoRklAVvXb94QSmnxsIsIITKzo9yCqHjm8FrgsXCBk4STW3jZXSf
	 dxv2fuq6Rf4HT2QTJZJb2fYFzPSXOY6S/5gxB0hPPbXGLKtJQdtG0ABO2WSFTdk5OCq8U
	 U19hPYaSNtdZqh8Y5OuKZLQi3krZ+hESWt/o/Zu/q+B843gBxcNxFv1xnUM8w04q9vCpD
	 lH647tYhrqETTki/BzRn0NRYqoIwJMsiOCSy5vI8ErPAGxDfVdpZ2DxM6W9wmWHumUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ezMsYoDeOJ+H33kEVZf5Ual/dAo93QzYQJFgid5wH4c=;
	b=GASPOWGoylc+lLwYwmJeF0QmOLmZkeTGYi8ONkicB2GYe+rv7uBqlnUeendYR4gqwjmp
	 L/oG43K5vTv7hyd9kS0TnrOraQMBVRtWimSMabfQFRoUN+Izmq/oUrk9T3xVWseUe1f6I
	 RuwAy5Qutj5N2B6i0SFNaZLb0vtSy88TZzC7n7OLt2P1CsbCMh+8P5ymNvMhIf4a0ZQmi
	 Ki7AlndRoJCKWGJiRD81HI57PwvGZVMIZc0KRI2OswBmopTL2i3gMqb7iPHWeFN6WEIpN
	 yfNWquGHdXhM6a7kdzWih23zIfsPyWXqVXSKFwaTeF7XL4BV9jX3qwl9JbFJ4ZMhHFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgprVzLL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361A2606A32F
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 10:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgprVzLL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF5021F00896;
	Thu,  3 Dec 2026 10:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295423;
	bh=ezMsYoDeOJ+H33kEVZf5Ual/dAo93QzYQJFgid5wH4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EgprVzLLMTFrZj66YzOaSlM3qK8Fs8xL0BSeKamUC7h+NTGcEo7tXODreVa+of28C
	 sfZyydAEqPk8RehSHnNl890ajSZdARRsHFJUuj4lb7vPgvvQnC1vYRRwK3OrjPIlK/
	 fqDoNBsgGmAh3ZJcLqi9umsaH54V7cMwVGZ/4udVBNevF0e9Bl7t2bknhzPpRgFzLb
	 iFWVY1kSp3AoS36Ah9AgAB9rWiXcgKvcAYZ68uXjFQwQ11zPODsz5j9DH8TbrBUTYw
	 2c9hn6rn6S+GGCZMHOpTbB8fKdH4jOQYrOFjBL6BdY82GHLPuPcQ31xq9D929EqU8j
	 KvRPPy/Gexvpw==
Message-ID: <sashiko-outbox-247626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] PCI: rzg3s-host: Drop read-modify-write approach
 for the R/W1C registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@kernel.org>
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261203093224.247349-6-claudiu.beznea@kernel.org>
References: <20261203093224.247349-1-claudiu.beznea@kernel.org>
 <20261203093224.247349-6-claudiu.beznea@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:57:02 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: rzg3s-host: commit log names PCI_PINTRCVIS_MSI instead of
  PCI_MSGRCVIS
--

commit bd4d2cfb8f9c8205f623ac50bc5c3221bd8dcdbe
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

PCI: rzg3s-host: Drop read-modify-write approach for the R/W1C registers

This commit replaces read-modify-write updates with direct writel_relaxed()
writes when clearing the RZG3S_PCI_PINTRCVIS and RZG3S_PCI_MSGRCVIS R/W1C
interrupt status registers.

> The AXI registers PCI_PINTRCVIS and PCI_PINTRCVIS_MSI are R/W1C.

[Severity: Low]
Should this refer to PCI_PINTRCVIS and PCI_MSGRCVIS instead?
RZG3S_PCI_PINTRCVIS_MSI is a bit within RZG3S_PCI_PINTRCVIS, while the
second register switched to writel_relaxed() in rzg3s_pcie_msi_irq() is
RZG3S_PCI_MSGRCVIS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203093224.2473=
49-1-claudiu.beznea@kernel.org?part=3D5
