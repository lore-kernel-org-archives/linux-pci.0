Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110348;
	b=bcOYhY4YPUuzgGGjdccxh/0nX6vzPYNT5m2KOlFSgGmY+DbMi5UCtyQ70s3GCvUdkPu/
	 vTItZ9/xf17Bpgzv3KRQT7Rxg9psCwfTvcqYlB78xT6V3VmQZi9/wPTPld+RhGLdAvFnU
	 MnupveU/4QU04SFCduryw17JmiT6EH1ys2Roc49uWvJsYYu4MuVJi+Es29A8kX3OVhxOy
	 ETeKChi1pl6ZsVWtLx5AgKWgby8tyQTTh9KU+ACog6jkBHmfOvvZeujjtWqO8B5GLXYsR
	 UoNTnSRer2f9I0RDo8l5dNvsoMm1srhF5NeDBH7MuH2BITV6e7jXcH9pdbu+3xnCdhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TVN89aMN2lgePccZy19uDAHwG6nXhZfA4BP6r3cw1aM=;
	b=bo6NCy5Z/JAQmx5IrxYiAUXgCC1d16DCd3Zr2Db7QkcV7GxRLeG27HSe3SDGqTJ5fUN7
	 ay12sxNrMB00Ss1kK8kLVtYC+tqxfGQtY4oZHe2ue/PEYVFgyIVmgiUPgYl4WNruH51sF
	 8qP9JohBHrld/NMYtsVGjTilGL4U7XgQOM16J2660FricJuxZP4KvhDj/IDd42zxRTPVU
	 inU0moKtmsvvXIp3xH6IuE8h6h9+9J0bSVIuWILKT6v6r6qp6yQWD5mF07FbgDaJ4rLsN
	 zeMR6UF3spf+Lzv6McISIYBa0CFhLRiDNwFWJeclqOXV1rDwUUqA9DhkR4fGh2wOIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6qsIU5V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB29B606A33A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 07:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6qsIU5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DFD71F000C1;
	Tue,  1 Dec 2026 07:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110348;
	bh=TVN89aMN2lgePccZy19uDAHwG6nXhZfA4BP6r3cw1aM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=i6qsIU5Vg9+zydhae4gmdvcFGAZMAktGalz7ViwMDXPaUOV3lQVM1mVx8EZJjj833
	 lVyqTZTFXkrjO1W5/tZj1QXkvFYCndaKNIa0oshtnil4j5ccwWYkse/2nbxpAy6NK5
	 trSrEYI4KKvSZFjtwVieEodeDRDBfHtruzJHPstv3hdABfwZB3vxPxMdofB6iOnK92
	 UqtIE8vhum47rLmDmch8CKqz+ZBjTGBzxA0WEQMZdVjgxhBRs8ugae9YE85O43oRFN
	 CuA5wuLl0EBG5pOkFzj/ENXgE5UPF3FENuxfgtaaYbD1tdfL5MH9ZV/kBkX8pktC4K
	 hvqp3EghjuAaQ==
Message-ID: <sashiko-outbox-242775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/PM: Reject invalid PMCSR when checking PME status
Reply-To: sashiko-reviews@lists.linux.dev
To: xianhutan@asrmicro.com, linux-pci@vger.kernel.org
In-Reply-To: <20261201072501.2340605-1-xianhutan@asrmicro.com>
References: <20261201072501.2340605-1-xianhutan@asrmicro.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 07:32:27 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [Critical] PCI: unchecked config reads in pci_enable_acs() [1]
--

commit 8c12dc3e4ecd98aae67c8154c4081c2845c8cd6c
Author: Xianhu Tan <xianhutan@asrmicro.com>

PCI/PM: Reject invalid PMCSR when checking PME status

This commit checks the return value of pci_read_config_word() and rejects
an all-ones PMCSR value in pci_check_pme_status() to avoid reporting
spurious PME events and writing back to inaccessible devices.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index de0d2fa15be10..36e6099af9a88 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -2485,6 +2485,7 @@ void pcie_clear_root_pme_status(struct pci_dev *dev)
>  bool pci_check_pme_status(struct pci_dev *dev)
>  {
>  	int pmcsr_pos;
> +	int rc;
>  	u16 pmcsr;
>  	bool ret =3D false;
> =20
> @@ -2492,7 +2493,10 @@ bool pci_check_pme_status(struct pci_dev *dev)
>  		return false;
> =20
>  	pmcsr_pos =3D dev->pm_cap + PCI_PM_CTRL;
> -	pci_read_config_word(dev, pmcsr_pos, &pmcsr);
> +	rc =3D pci_read_config_word(dev, pmcsr_pos, &pmcsr);
> +	if (rc !=3D PCIBIOS_SUCCESSFUL || pmcsr =3D=3D 0xffff)
> +		return false;

[Severity: Critical]
This problem wasn't introduced by this patch, but can unchecked config
reads in pci_enable_acs() and the Intel ACS quirks [1] corrupt
PCI_ACS_CTRL or arbitrary MMIO space when a config read fails and populates
~0?

In pci_enable_acs(), caps.ctrl is read without checking for a failed read
or 0xffff before modifying and writing it back:

drivers/pci/pci.c:pci_enable_acs() {
	...
	pci_read_config_word(dev, pos + PCI_ACS_CTRL, &caps.ctrl);
	caps.fw_ctrl =3D caps.ctrl;
	...
	pci_write_config_word(dev, pos + PCI_ACS_CTRL, caps.ctrl);
}

Similarly, pci_quirk_enable_intel_lpc_acs() reads INTEL_LPC_RCBA_REG into
rcba without checking for ~0; an all-ones value passes the
INTEL_LPC_RCBA_ENABLE test, causing the quirk to ioremap() 0xffffc000 and
call writel() on it.

[1] https://sashiko.dev/#/bug/linux-184296e9-829b-490a-84f9-32f74e109f5e

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201072501.2340=
605-1-xianhutan@asrmicro.com?part=3D1
