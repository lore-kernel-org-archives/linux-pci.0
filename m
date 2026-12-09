Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852480;
	b=a/hJzOMep6U3KhwMKW1wbG6UeX4rFd3nkl3U4jE0n8Moh8PgA5sipheCaWXBFnCAo2Z4
	 8G2zY47+pKgTSF9Ra245MN/GmfvmFy0iaXOpuMdhEFANAH5AF9SXuWCnGIRqXfYCCy6S9
	 qAkvSzPJuwPrzJpkT3X6raCh3Vso2xurepD39O8/KUFVgw/ds+YgLdYrsvc4KPyyPDyi+
	 OA3Ldmmq6nKv6QHnWlW6G87WFh8qYYnnCNgN1EUUkIfneCUq5iaHyVv/eFrS/BDoS9gNG
	 JQmRc2gjiNfJ6kuheAW2GeHsSJPgjWraHr23JS/zhBxki++kx5WnPetfT7jKWrBhh5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HGKNp2XxXTNQxve35VhP8V5O8vTWO2tJ32bKjIdxlMI=;
	b=W8Nbb76M0ByHG0IqLP75CmKjZg/YEFOHwXBk85Q2DMtdMvlxQ5TuQGSKsrG8/eUo5t2K
	 un6nmBDXzJeLUtAwlTBCL0tpt9mkoo2LMY7MP18xo91IhWiDb9cDdQgK0UtxPI4LjuniF
	 ltJQpP3HMyuqEy+UCLApK6RId+N+bPDuLiKieFvN4Ne2kvKaFxX+AmbZAY/sQM1efu+4t
	 kMssL6ms32c2TOBr4lt+RDcnREwhqt/DKUdxC9rkylpdOHy02BuHCHB8FJAQsGcttAwqe
	 32DrjXNj7lZ8EmpN5Qk4Op8R00Le5p+mroJ4HK1gQm+9hZTgiE/wc312TfNIE9yNRBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfGAMEI1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB4F606A323
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 21:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfGAMEI1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679051F00A06;
	Wed,  9 Dec 2026 21:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796852480;
	bh=HGKNp2XxXTNQxve35VhP8V5O8vTWO2tJ32bKjIdxlMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RfGAMEI1F7YZolUgEq6Tw6u7pAGORXv5pI8Lt+Yl3zPxg9e99oG3QVV+k0QX4v1gW
	 PWqSQDXIc38sV70zJatqunuszNMKogCzC07mam+Vkz3ic2NDgG/+8obgfYMkXwHw6Y
	 U4SLvGg7iKdg6BqgpCBhPn7SkoaT+LlGoErwIvP0RD82bXZXypL80nkkMOeBBYngbm
	 U+1Zxg4MLQm4InPx4wEpGhZN7GBERzVPdZ02ooK/wTpn5Zoorc2Fzr0R60tJi7OWyS
	 iSJi8CiBUegMSfbTCIQpRPWrpihIOk5Zs4k+swKcBe60Fq+j8UIa47ICex8UXaTVsP
	 LTu5hpf8vNfXw==
Message-ID: <sashiko-outbox-259760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: Limit MRRS of devices that can't match their
 upstream MPS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niklas Cassel" <cassel@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261209212528.3968087-2-cassel@kernel.org>
References: <20261209212528.3968087-2-cassel@kernel.org>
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
Date: Wed, 09 Dec 2026 21:41:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI: MRRS clamping misses endpoints below mismatched switches
--

commit f1b78c38ef26b29e89138204bb745906223e1f64
Author: Niklas Cassel <cassel@kernel.org>

PCI: Limit MRRS of devices that can't match their upstream MPS

This commit adds pcie_mps_smaller_than_upstream() and uses it in
pci_configure_mps() and pcie_set_readrq() to cap a device's Max Read
Request Size to its Max Payload Size under PCIE_BUS_DEFAULT when its MPS
cannot be raised to match its upstream bridge.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..a0c43e1996475 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -5926,6 +5926,22 @@ int pcie_get_readrq(struct pci_dev *dev)
>  }
>  EXPORT_SYMBOL(pcie_get_readrq);
> =20
> +/*
> + * Return true if the MPS of @dev is smaller than that of its upstream b=
ridge,
> + * which may then forward TLPs larger than @dev accepts. pci_configure_m=
ps()
> + * leaves a device like this when it can't lower a hierarchy that is in =
use.
> + */
> +bool pcie_mps_smaller_than_upstream(struct pci_dev *dev)
> +{
> +	struct pci_dev *bridge =3D pci_upstream_bridge(dev);
> +
> +	/* MPS and MRRS are of type 'RsvdP' for VFs */
> +	if (!pci_is_pcie(dev) || dev->is_virtfn || !bridge || !pci_is_pcie(brid=
ge))
> +		return false;
> +
> +	return pcie_get_mps(dev) < pcie_get_mps(bridge);
> +}

[Severity: Medium]
Does pcie_mps_smaller_than_upstream() miss endpoints behind a PCIe switch
whose upstream port could not match an ancestor bridge's MPS?

It only checks the immediate pci_upstream_bridge(dev).  If an in-use Root
Port hierarchy runs at 256-byte MPS and a 128-byte-MPSS switch is added
with an endpoint behind it, the switch's upstream port stays at 128 bytes
and its downstream port inherits 128 bytes.

For that endpoint, p_mps is 128 bytes, so pci_configure_mps() returns
early on mps =3D=3D p_mps or succeeds in pcie_set_mps() without lowering MR=
RS.
Later pcie_set_readrq() calls from its driver or vfio_exp_config_write()
see pcie_mps_smaller_than_upstream() return false and can raise MRRS.

Reads larger than 128 bytes then get Completions sized to the Root Port's
MPS.  Since switches do not split TLPs, those oversized Completions cause
Malformed TLP errors at the switch or endpoint, breaking I/O and
potentially triggering AER/DPC recovery on sibling devices.

Walking all upstream PCIe bridges in pcie_mps_smaller_than_upstream() and
clamping MRRS in pci_configure_mps() whenever it returns true under
PCIE_BUS_DEFAULT (not just in the pcie_set_mps() error path after
mps =3D=3D p_mps) would cover multi-level hierarchies too.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209212528.3968=
087-2-cassel@kernel.org?part=3D1
