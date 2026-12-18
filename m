Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627924;
	b=TJlXiK/g159SSDJ34wxI1CGUjqzxP2wKDj1wHalxWB9wWWLxqcVzqgAaqH4UfuRSrdml
	 /o1Do8hGGAQBn58LAN5YEYJKejtbu/rTK+ITWedts/k9jl+5d3DsRw5M6sJDksz8P7v6l
	 m8VpkbZZQOIdgCiQj/xeHOUmbEiSBaejxfXCVScYnE5QIw1GLYdK6s7O4Lz6I6zrnom5D
	 eT4tX8DZAbKiqRHyPOBN/mRz9u9WIjn8ic1wI+ZlFcNsLAOAFjksTXvlSkT2Zk4W0GJ5n
	 FBvuQEm0/C/X+FFUJzwzn6JDz4F+oqRNxWCPxkw86mCrqXrqU31gx9hErFSGb9GtfLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MUx92Zf/54Q00XnnIrhC6JFMluHXzdPsgREZf6/ALLA=;
	b=eGDtOqgfJV3scxxM+QojT0gqFf3UgSgR6S+BKYX9c2uRUGz5/t8lsoM96OY+zxG3Nlkn
	 hE40BDJCjy9M8axS1lLD0+/+IMD+xUZQBUAMa64QrY3VAMeoNyEHMrcdG8gvM0/Mx9n7O
	 mZGL+nJIzVbsKViQQoRn/S5k+UJFXEXVAL2CONW7OQeUAcNMNvnflAB6hXo73t5hG+MJt
	 VvrO5ymTMV1YYWScu+YDYszAQFaoXHKqauOhOr5nlFODYCKblQqwi8oUjW4+w3KPl2Jq7
	 nKYC8IL72P9EXjxxpcSue79aPYRP57osBomedtrr4ZcCkJd3qb7GZnCvSWKSg4EUhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/QOVq1u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D893606A6A7
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 21:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/QOVq1u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369E91F000DC;
	Fri, 18 Dec 2026 21:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627924;
	bh=MUx92Zf/54Q00XnnIrhC6JFMluHXzdPsgREZf6/ALLA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=F/QOVq1upV6ADJy/5C34eaD3JKqi37y+oxkzJQIhHM5WJLfCtluvn7eq4N025k+v5
	 Ay6NaUMCkuUkE4J1bgB4MbqYF+Q30sCqupkfIaUslJGtJu21J+YAMdJBFSYLaacMOm
	 WZ+a4ADJ3TYNgamQl360IxkLPEa4X5fjdcB3vXOp584WEp6yZxGpnRceHJ/52uGsX1
	 jbKAS4AEvpwF+VQgi5VkHCOuXtnbMjAQFZgGz+WA2B0zAgrsUzi8ip3jzE47l7VWk7
	 ZQIRbFmePTrWb1K6J7qeUw48uli4IVpZHboAJGgeb+YCz/hT5YE2/sF1GYPUWhSS8g
	 HVcxQppeilrmQ==
Message-ID: <sashiko-outbox-278672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI/DPC: Handle containment triggered before port
 enumeration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261218204843.2828619-1-rathodpriyank@google.com>
References: <20261218204843.2828619-1-rathodpriyank@google.com>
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
Date: Fri, 18 Dec 2026 21:05:23 +0000

> While DPC Trigger Status is Set, a Downstream Port holds its LTSSM in
> the Disabled state (PCIe r7.0 sec 7.9.14.4).  DPC interrupts are only
> generated when DPC is triggered while DPC Interrupt Enable is Set, and
> dpc_enable() clears DPC Interrupt Status.  If a port is already in DPC
> when Linux enumerates it, e.g. because firmware triggered DPC before
> handing control to the OS or because a previous failed dpc_reset_link()
> left the port in DPC before the port was removed and its parent bus
> rescanned, nothing ever logs or clears DPC Trigger Status, leaving the
> Link below the port disabled until reboot.
>=20
> Handle pre-existing containment synchronously during device capability
> initialization, before scanning behind the bridge or binding port
> services:
>=20
> - In pci_dpc_init(), when the OS owns DPC on a Root Port or Switch
> [ ... ]
> subsequent bridge scan, and avoids re-running pcie_do_recovery() on
> pcieport rebind after subordinate devices have already received
> pci_channel_io_perm_failure.
>=20
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218204843.2828=
619-1-rathodpriyank@google.com?part=3D1
