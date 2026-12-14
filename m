Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277749;
	b=3G6A/oyOVWj14LAayp9vTMconj9WbgRf5YzmJxfqAP4ETC/gdRiV0kqjtYR6Azi2d7A/
	 DYaoLh5xL4m0MwZcxOC8CWNHqcIdCCkRqHTb59/dU/vhVpUEZrEb26znQEJ40e2NerNHk
	 PJQZ4T7+Eh1gRK/nKo8rz1E7YSquH8y67Bj/pNRf5wyleYMY8/eju+ch6j88IzDuAH7av
	 v2obP2KnKG7aI/7SdzB+8mgDRSuu93YbBM898vrjq1/KY9Z5m76q2pDEqWZifxRO6jVr2
	 AfebEQJ66OSCxH4bBnbJeGSKMXLid7/mNo7oYDQ+JN/cLvYF8m36BpxxQovLh6QFDBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277749;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n1+kAfopQofo2UKdNUGyvigixn73a70iJ/vyrT1e3PI=;
	b=gPjpNLtUpljKfp7TLhqG9Z9ZYoTfOnUYjwNwCzQPjgGv+BR1/yRI6zZ/4R4TwEQDBsSL
	 f3WdLwpmYSGUO+mzD1c1FsI4l5RVgn/+3f9CX2vK+GjcBQaQGqRldqsqA5ddeT+u74tmJ
	 vrpU4rNvvf/66wIkN8/Ibor/tdjKwvRI6GtG24AnMjmTZKsIhPqnah0Fn6DnL8KKh9iLZ
	 RmYueBgZkDUoLEqwR2/CUnSfbg/VdGozeIWuHehAZyWlM+lc+rC61QrkMMNneKZAVQ3V4
	 gXLySs/mszYwsRbFdwCnYEcrXW45G/HweJTUlPQVwlbtDAc1Hfbrb2pFLZEwZ4ghLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSo4Gi1c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F92606A31D
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 19:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSo4Gi1c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C78541F00936;
	Mon, 14 Dec 2026 19:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277748;
	bh=n1+kAfopQofo2UKdNUGyvigixn73a70iJ/vyrT1e3PI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KSo4Gi1c94TCCTs1811RyQ+KFWbJgvSnXiJQOM9HjhsNKiqJlGDPIfwn7ekAG3n/j
	 Avfa4LV81AyuIzmDpFYhauj9WGobQa7DYTY7i0J7S7y0EVAdP5RkYm+GKjAjuIGNAZ
	 XCRYl31PMUAOKZtPB0mfbXzUya70Q1zkbYMmvVwLD6ZTVlgsxWU4TJg3+ZEUcJ9JZ1
	 cDi/C8gW1aulUF69VsSuR0uA9CfFWnls8GwhV6jWWdakRISyvIWYNICrIl7A/QybaB
	 w1imkfd95+6aglPGGzRs2CNY5kILrgpCePCPKNRENt8IQZzHT2KNHY7G9t0H5qz7q9
	 lsohqG2iIIRoA==
Message-ID: <sashiko-outbox-269381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/18] selftests/liveupdate: pci: Add a test with an
 endpoint below a root port
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261214182938.3188494-12-dmatlack@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-12-dmatlack@google.com>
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
Date: Mon, 14 Dec 2026 19:49:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/liveupdate: take_snapshot() reads DEVCTL2 without PCIe
  v2 check
--

commit 12dbe33ea14ead8065b6a4504898ab8b9f1d5f94
Author: David Matlack <dmatlack@google.com>

selftests/liveupdate: pci: Add a test with an endpoint below a root port

This commit adds the first PCI Live Update selftest (pci/luo_pci_test)
along with QEMU VM test helpers to verify that a preserved endpoint and
its upstream root port retain their PCI configuration across kexec.

> diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tool=
s/testing/selftests/liveupdate/pci/luo_pci_test.c
> new file mode 100644
> index 0000000000000..d76174968570a
> --- /dev/null
> +++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c

[ ... ]

> +static void take_snapshot(struct pci_snapshot *dev)
> +{
> +	uint8_t cfg[CONFIG_SIZE];
> +	int len;
> +
> +	len =3D read_config(dev->bdf, cfg);
> +	if (len < PCI_CFG_SPACE_SIZE)
> +		fail_exit("Failed to read config space of %s", dev->bdf);
> +
> +	dev->vendor =3D cfg16(cfg, PCI_VENDOR_ID);
> +	dev->device =3D cfg16(cfg, PCI_DEVICE_ID);
> +	dev->command =3D cfg16(cfg, PCI_COMMAND);
> +	dev->bridge =3D (cfg[PCI_HEADER_TYPE] & PCI_HEADER_TYPE_MASK) =3D=3D PC=
I_HEADER_TYPE_BRIDGE;
> +	dev->secondary =3D dev->bridge ? cfg[PCI_SECONDARY_BUS] : 0;
> +	dev->subordinate =3D dev->bridge ? cfg[PCI_SUBORDINATE_BUS] : 0;
> +
> +	dev->pcie =3D find_cap(cfg, PCI_CAP_ID_EXP);
> +	dev->devctl2 =3D dev->pcie ? cfg16(cfg, dev->pcie + PCI_EXP_DEVCTL2) : =
0;

[Severity: Low]
Should take_snapshot() check the PCIe capability version and bounds before
reading PCI_EXP_DEVCTL2?

PCI_EXP_DEVCTL2 only exists for PCIe capability version 2 and later (see
pcie_capability_reg_implemented() in drivers/pci/access.c). On a PCIe v1
bridge, dev->pcie + PCI_EXP_DEVCTL2 reads an unrelated register past the
capability (or past PCI_CFG_SPACE_SIZE), causing false ARI check failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182938.3188=
494-1-dmatlack@google.com?part=3D11
