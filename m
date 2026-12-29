Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514091;
	b=Dv3ExO3KeLE+gxWGda5LYDpC9GXM0DbTuTTMo/qtXuIF2ZoFirqSmHfAfv01766x9nHq
	 ueofQCJtbxxd8wKHqJOxw3wy5AtYX1StNMkHIofBAuQTa34eA7mGFETkRSdmm/RuPMYZg
	 h9KhRmj0cweTjGyVy2T3Pi08W22u8lq/kkqpyCYDeEJWcLIV2ameO5Wxzu5dUs6aGKDkr
	 MM+R5NIL1DEU7Inh+ZykOVeleOYqUg2To8cmPjH2wO4vNRrr5MGq62R4LTnQ44u11N+H1
	 3I/TcLdxW4wP3UJ0XlxEtON4U1XzOBskdVvYJwZqBuZBDhtfV5YIFgq7mfgAquSv7qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2MJRzinx1u4U6+rTX4H7D3B3NZQEf/S0GpRR+lOOraI=;
	b=T0X/0QvCFLXe2mEFTkCny4iUGlKKrRHB6oRC30tc0eF+9YkeIgVxoUpi4NMXwRMDrLzh
	 5AAewYA1gp1XK/oMYXQ/ZsbPZrk25ZDMg3WGTJcNySgO8S0e4tT3qMWIkwVMWBC9KxEe4
	 s2bxluv4db6jxr7JytHVbEoXAyx387mZZPo7vb5V9vO21a8A0raHPT9mVviYYPvDIyKGr
	 m0bcZw+o2YkK1UsOEzY1e+IfMqq0asKrg+IuSCZT9dWwAqwtxiwME2KfkST23D4HPs/fp
	 p0CrEPt8j9NCn0LagjNdslbrnDh28xoN/DAr7xhZCXFH32bFa9HFi0vTBM/Pg3K3maw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbXJl2eo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E66E606A684
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 03:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbXJl2eo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 578031F000D9;
	Tue, 29 Dec 2026 03:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798514091;
	bh=2MJRzinx1u4U6+rTX4H7D3B3NZQEf/S0GpRR+lOOraI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XbXJl2eoEeqHRYKC7Q6CcNokqWAX2wMX2AZFbA16F3ZxgI09G6GH7Mzc/KCCcR1s7
	 CAiVKYwzlfz83VYqJORdZQauNyPhHZkUPg8TGBQC0UX4eWf7fT457LvWq5c0bTofp5
	 NeORBEX9RPU4f7Ry6UkIkxI4r/E5wwxa7ze7LUFzLmnjfstthegnKNa6FB0KSaXNLN
	 V4yk9mtFER4OuIpLq0QIcX4BOA87GAcH+8zTy5rPgokLdlXkHBk+HliEpJEbDiQPks
	 biQqTVlRjc6WOFwWWjtNlq/ntaMBq22rKhGl3yxC2906N7mnM4mZKiuHlM1VwrR/0c
	 O3XRSdzBJkXqQ==
Message-ID: <sashiko-outbox-291125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI: Release the WAKE# GPIO if wake IRQ setup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2hlcnJ5IFN1biAoT1NTKQ==?= <sherry.sun@oss.nxp.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261229-pci_wake-v3-1-a94604f0545e@nxp.com>
References: <20261229-pci_wake-v3-1-a94604f0545e@nxp.com>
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
Date: Tue, 29 Dec 2026 03:14:50 +0000

> From: Sherry Sun <sherry.sun@nxp.com>
>=20
> pci_configure_of_wake_gpio() stores the GPIO descriptor before setting
> up the dedicated wake IRQ. If IRQ setup fails, the device retains the
> GPIO until removal and pdev->wake remains set even though no WAKE# IRQ
> is available.
>=20
> Return the setup error from pci_configure_wake_irq() and release the
> GPIO on failure. Store the descriptor in pdev->wake only after the IRQ
> has been registered and its trigger type configured successfully.
>=20
> Fixes: 071e245ab749c ("PCI: Add support for PCIe WAKE# interrupt")
> Signed-off-by: Sherry Sun <sherry.sun@nxp.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-pci_wake-v=
3-1-a94604f0545e@nxp.com?part=3D1
