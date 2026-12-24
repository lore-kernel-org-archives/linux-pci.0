Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095219;
	b=rfPfdmQF5odb3kVejR1vDXHhzNB4DIufWxfYEBSOro+HdsFDjCuG/KFZIKnPWicLrUNC
	 dkbjiiOPTZUUJZolSZhQwGYwZJcwMT17QvZMaACdE/K0m4WQikdwfJ81K47L8I3WP308d
	 2vR05dOwuGuJ9hglOxugTzCVgEWy/eT8KrEFDrFjLEamVFdF7tAFM8CzY0XQ/VsYRJ/j/
	 05hU5sDjzNeititdE0D5AKw8WGSmqIKVo/z1o21p9xek3FEXYCrqaiuWsxBgUKVv8okAi
	 9/JlhXv3h57KTQgDcLMVDgAaJ3CF0oWLOXNnmzTdxQcKbGYQjIFhwFGfJT+qbwljsQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=odEAXQ9nX2HLzylZlxqgTxMS9aTxKnYkMuwN8GTAnhE=;
	b=twhM4lscVd/7guHpAD0sqgSCKk5XZOtkHEmQbliD0JTkmK5kM6coFLMEs5wSBgzEzLUE
	 zpXfQic6w0X9HiGmtOgHfJ8DKQIt48NBX4ELqXEQ9zixbxTcYMQQbQjkxVCuv65h08hoc
	 A581IpB1WiH2fWkUA6sosIOjNxqo3E8R58Gxr1PKgu0Uw6sGV+uNDk64ulsMXgiayJkFO
	 p+xLTU6rQ47B05ArLAzDyyfRxMvJSdNnilzBnMTRl1nf+jinUm7dgWTugGXYj7qgCDqlr
	 foddD9XdNwEWBZ9g2GLQQy0YVoaNfNCOLmKLIeGCLCk73GUm3Iy3QX/uCYnEwcPLI1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpXt6k7l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A615B606A684
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 06:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpXt6k7l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 701871F000E7;
	Thu, 24 Dec 2026 06:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095219;
	bh=odEAXQ9nX2HLzylZlxqgTxMS9aTxKnYkMuwN8GTAnhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kpXt6k7lAk344PrBPg3MgiRvYoKm8QcGIbu+FtddSmioOtUJF7UurzJSWZZTYkxuc
	 PBuFrJ8ex0YW1G2/KTV4XTtcvMA49DEfcv9AH87EHJ3gdzpPVre5nENeLV6KZMLMFy
	 2pWdfNZlwiaz0rRAcINjQGdWSNdxJhO4ebyzM5A2kT4aktrFNGimn7aGbJ6tPNwJZ5
	 h5ZgQ5B475WT3q3jAEXWOV1EkhfVgLMjBncwfhx82mYr2Q47bKJA5yXgFGV02Y0Wg5
	 YUE7nfkf6AL41iNh3r6sBZWfzEtv89OO4FsvSdr8ribCLtxaPSgl2p7bb9gKk3otsS
	 g2B34xAklMwDQ==
Message-ID: <sashiko-outbox-286952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwrseq: pcie-m2: add QCA6595 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261224-qca6595-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com>
References: <20261224-qca6595-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 06:53:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
  binding
- [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
  0x1102
--

commit 454a8f80e6cc244501e9bdafa25fb3b3854e65fa
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

pwrseq: pcie-m2: add QCA6595 support

This commit adds PCI device ID 0x17cb:0x1102 to pwrseq_m2_pci_ids[] so
pwrseq-pcie-m2 creates a dynamic bluetooth serdev node with compatible
"qcom,qca6595-bt" when the device enumerates.

> diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/se=
quencing/pwrseq-pcie-m2.c
> index 56c5d51293c10..48f437c867950 100644
> --- a/drivers/power/sequencing/pwrseq-pcie-m2.c
> +++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
> @@ -215,6 +215,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[]=
 =3D {
>  	  .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
>  	{ PCI_DEVICE(PCI_VENDOR_ID_PHILIPS, 0x3003),
>  	  .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> +	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1102),
> +	  .driver_data =3D (kernel_ulong_t)"qcom,qca6595-bt" },

[Severity: High]
Can hci_qca bind to "qcom,qca6595-bt"?

qca_bluetooth_of_match[] in drivers/bluetooth/hci_qca.c has no entry for
"qcom,qca6595-bt", and no binding under
Documentation/devicetree/bindings/net/bluetooth/ documents it.

Because pwrseq_pcie_m2_create_bt_node() uses id->driver_data as the OF
compatible string, hci_qca never probes when 0x17cb:0x1102 enumerates.
serdev_device_add() still succeeds and leaves an unbound serdev device
occupying the UART controller.

[Severity: Medium]
Should this entry use PCI_DEVICE_SUB() instead of PCI_DEVICE()?

Commit a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and
WCN7851 UART BT variants by subdevice ID") switched the other Qualcomm
entries in pwrseq_m2_pci_ids[] to PCI_DEVICE_SUB() because Qualcomm M.2
combo cards share PCI device IDs across UART-BT and USB-BT variants.

With wildcard PCI_ANY_ID matching, any 0x17cb:0x1102 card with USB
Bluetooth or a different SKU will still get a UART serdev node and hit
a failing or mismatched probe.  PCI ID 0x17cb:0x1102 is also absent
from in-tree Wi-Fi and MHI drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-pw=
rseq-v1-1-b22d16c4fe78@oss.qualcomm.com?part=3D1
