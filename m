Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015821;
	b=pgINp85RYscMbnr8JWW6V1D8ExuAieaU6UspqsmkepIFwmIiHPHSuBYJ/eT3roxj5hf/
	 RFOZYh1qUyXBkkG/wYlkZOVviEjbrVuhQg9jfhx+ACCPPcwDsLkhRnTFFrA4utbSVTWvQ
	 mB6f93VGbkWygJL9SEwzujA0ytjzKb5OFb7BpIahsU7RJBsyIh+TQvGZojooWzIRKujY2
	 kvx1LE5FAG1uoIVPXOqI4tQ8J8IMndpKG8dFUXTbKfWYJb3x9e6S/JCfUzsxE7Avu9xHo
	 cLMNM6EeA8Dphwneqbm50t3PRvhCcR0CqFFr+ZAFMrEuGa6x07fpA9pKNbJb/XCGAHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qE1TqjdUoDuhWozTWfa2SkapmmjH2+rQL3JBzwS5leM=;
	b=cIsuP2wNHnAdSQ8uVa7VAvuAzuJ2mGUdOg69OpM9nI62NyndvLiHUxAW3Hmte0I0ltIp
	 fcx20EJYR+7QSoFCXzSq0MBF1E/yiIhoeI6wSXMoHYH+eF37WP8sQYNYnu/2RHGTGNdOo
	 bjk9VRJMa4pUxDgRnd5HOeEpEhP8Fx/SwHIcXNVGsVxMfnjZygHfGCL7tWDZfGq6JVgxO
	 sHwyFqbZlMkLlf6/BhxtPKxRZ0eiEvzbPnz3bz+H5lK8OckwB65Xi6vln1b1ouVolEoKw
	 MH4fMVP1+ZV0demcMlPFAvElItKJmkpXpX5qJKkU/J7MDL7UemCTQ1Q0TygH4urjCpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtzCl9mG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7923606A33D;
	Wed, 23 Dec 2026 08:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtzCl9mG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7D21F000DB;
	Wed, 23 Dec 2026 08:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015820;
	bh=qE1TqjdUoDuhWozTWfa2SkapmmjH2+rQL3JBzwS5leM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EtzCl9mGztulEcunjoyT5zehyuIXIAz4E8WeivqpiyHhMaYnp5P4D68Ohr1ML2pE4
	 FLSCa7W9FzTtPIgtvIea4+1vL1BIwCKqhqyacMlr4VdxDjiSguN1w64n3w6QD06OA0
	 1uxflXEDiVOVd6/Q8a0vMv2RLV8ghzHPCSmGYq6pzohQuuFzJiNpu6Zh3q6CS4HBgJ
	 uATjz0y3N1ZXKe3PAIdHIdPqEtBVNjqq44zuEC+giBHqta+YtZhQNAyAWHYc13a8kN
	 74h/qzV5tycDRn5Ro3wfVxr2rqvtk3TMJyQMmwMpQECRIAIF5BcumSiDh+CBaHzcS3
	 hyv4H5/Pwuung==
Message-ID: <sashiko-outbox-285827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI
 device ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Deng" <wei.deng@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
 <20261223-b4-qcc2072-aux-v2-2-477c63dbf9fc@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 08:50:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pwrseq: pcie-m2: wildcard PCI ID 0x1112 matches USB-BT
  QCC2072 cards
--

commit 7ac6123593654aedaf9fff4deb4d9933aaae0470
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

power: sequencing: pcie-m2: Add QCC2072 BT PCI device ID

This commit adds the Qualcomm QCC2072 PCI device ID (0x1112) to
pwrseq_m2_pci_ids so the M.2 power sequencer creates a "qcc2072-bt"
auxiliary device for its Bluetooth interface on enumeration.

Link: https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kern=
el.org/

> diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/se=
quencing/pwrseq-pcie-m2.c
> index 43eab3582d535..8f036eb492d2f 100644
> --- a/drivers/power/sequencing/pwrseq-pcie-m2.c
> +++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
> @@ -242,6 +242,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[]=
 =3D {
>  	  .driver_data =3D (kernel_ulong_t)"wcn7850-bt" },
>  	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_FOXCONN, 0xe=
0ee),
>  	  .driver_data =3D (kernel_ulong_t)"wcn7850-bt" },
> +	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
> +	  .driver_data =3D (kernel_ulong_t)"qcc2072-bt" },
>  	{ } /* Sentinel */
>  };

[Severity: Medium]
Can this bare PCI_DEVICE() entry match USB-BT QCC2072 M.2 cards as well
as UART-BT ones?

QCC2072 also ships in a USB Bluetooth variant (drivers/bluetooth/btusb_main=
.c,
USB ID 0x0cf3:0xea00).  Commit a39ac4651e3b ("power: sequencing: pcie-m2:
Match WCN6855 and WCN7851 UART BT variants by subdevice ID") converted the
other Qualcomm entries in this table to PCI_DEVICE_SUB() for this reason.

On an M.2 Key E slot with UART wired, a USB-BT QCC2072 card will cause
pwrseq_pcie_m2_create_serdev_one() to attach a spurious serdev and
qcc2072-bt auxiliary device.  Its uart power sequencer drives the shared
W_DISABLE2# GPIO, so disabling it can turn off the active USB BT radio.

Restricting this entry with PCI_DEVICE_SUB() to the UART-BT subsystem IDs
would avoid matching USB-BT cards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-b4-qcc2072=
-aux-v2-0-477c63dbf9fc@oss.qualcomm.com?part=3D2
