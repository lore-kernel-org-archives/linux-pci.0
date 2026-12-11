Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947559;
	b=baonukGKt6jy7iDMI6d+79LZvJWWdtU9CvIAIFkwI0FNl614ClRmxvTgQ+IIrX3xtdSd
	 naZ8jO5HyygaKXKzI9S44DaKx1x6Jkri6pcQnYRXOF1wHB2FOcN63L7a+RTKJeIZyvxAJ
	 yZIfu7EWCfpT1raJ6kRLtahXpHxQ3s0Wl71IG2uC0vBTlI4f5LmaXJSgR446SxJwLWfuM
	 x2eUNjVJdfvUXEG4ilpRGboYkh/8+b6vbdV1n00Hz8GZb66RWRQ6BblX2GrdB6arEZnlq
	 x8SA5tzblMQfQ8iroNXSmnjggOW8djWKggMdMXMues0enZ+LzxHBWBvUBYCDooGRPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nGahCM9AXRCVCtjWIebKCpZZeCkmywdZDnFd+YpWvPI=;
	b=QSRgasDRhq4vZ627vi0CjJtXw9zz85BMTuMTquXJc2WFN/EgjGcVqXQBFDbJB4QmF4FK
	 59zuIbaWBJsyVLkmm1BTXMrTC7VVRQk9CLyrI2s0mPPT7nV4OK6mVLjK4Y3ZHwsxoid/x
	 WLhoCL/L+MvwbP8Vu+M7iOG8atuClZP92NKD5EPMAABEWJ7J/yEPF9Bcv6QD88C7T8lus
	 LySf8oDoLXv+O3l/gesRUrf3uYsazzNmUsCE9TNjKgu4EZOl1QSuNk4hB9HYzNEVqP9sH
	 ilGuxKCvaXJXmzK8PTXwUcc/fvP/HhAJdPWW4RPUF0nsRYCJsLNfgBQS21Fbz9NOfGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7W7Al3p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE87606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 00:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7W7Al3p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67A391F0093B;
	Fri, 11 Dec 2026 00:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947559;
	bh=nGahCM9AXRCVCtjWIebKCpZZeCkmywdZDnFd+YpWvPI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I7W7Al3pKxjCULdjsrvr+atgbuhNsKceGWjJuVmGSPx2QovZIwI86ZWr+r2Qyl90c
	 ZUQT9AihyZi3yZwtNmRl2DvOYs2OZQHCbtN1TWtAj436FNxABRCVcZO++I2FUHKijD
	 0+4Gs18h1BbtI4M13fboodJ0VpWtoxeVUU8tA8rbrS/emKC57IPYAIaQNVH8fRD3Za
	 q77CGJ7N5+0lXuPMupmuae22tjWlnprvi6gVICClBpDufF3ZTWu9ARlfx0weFJ+J8g
	 sc65AuXgyt8zfaZDRYH78Tn4Y+GvnK2q1nefDH9UxSk7yaU6+acJzLzFU1XSLAseTW
	 XnQDxlBtSZWHA==
Message-ID: <sashiko-outbox-262236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] PCI: Save Root Port state before resetting it
 with reset_root_port()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210234128.373447-2-rosenp@gmail.com>
References: <20261210234128.373447-1-rosenp@gmail.com>
 <20261210234128.373447-2-rosenp@gmail.com>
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
Date: Fri, 11 Dec 2026 00:05:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: pcibios_reset_secondary_bus() clobbers saved state on
  retry after failure
--

commit 40687ae8d168c5327d70f16fc1b973ceddcbcec7
Author: Rosen Penev <rosenp@gmail.com>

PCI: Save Root Port state before resetting it with reset_root_port()

This commit adds a pci_save_state() call in pcibios_reset_secondary_bus()
before invoking host->reset_root_port() so that the Root Port's current
configuration space is saved prior to reset.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index e2607cc84ff1c..50e8e248058a8 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5100,6 +5100,12 @@ void __weak pcibios_reset_secondary_bus(struct pci=
_dev *dev)
>  	int ret;
> =20
>  	if (pci_is_root_bus(dev->bus) && host->reset_root_port) {
> +		/*
> +		 * The state saved when the port was enumerated or probed may
> +		 * predate changes made since, e.g. memory decoding enabled
> +		 * once a device below the port was enabled.
> +		 */
> +		pci_save_state(dev);
>  		ret =3D host->reset_root_port(host, dev);
>  		if (ret)
>  			pci_err(dev, "Failed to reset Root Port: %d\n", ret);

[Severity: Medium]
Can calling pci_save_state() unconditionally here clobber the Root Port's
saved config space on a retry after host->reset_root_port() fails?

When host->reset_root_port() fails, pci_restore_state() is skipped while
the saved state is still valid.  In qcom_pcie_reset_root_port(),
qcom_pcie_host_deinit() wipes config space and dw_pcie_setup_rc() leaves
bridge windows zeroed before dw_pcie_wait_for_link() can fail with -EIO.

A subsequent reset attempt then saves those wiped defaults over the valid
saved state, so even if the retry succeeds, pci_restore_state() leaves
downstream devices unreachable.  If rockchip_pcie_rc_reset_root_port()
fails with controller clocks disabled, a retry also reads unclocked DBI.

Skipping pci_save_state() when a prior reset failed and left the port
unrestored would avoid both clobbering the saved state and unclocked reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234128.3734=
47-1-rosenp@gmail.com?part=3D1
