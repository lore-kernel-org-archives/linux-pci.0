Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872363;
	b=lTPX0IjBmfQsCNk+LXXuvZuFO8zdmAsIV/GgK7mqJqsGbn7Dy8nwWZjIwCEVtNfFtepF
	 W7gLhOHbz0yUVEG2Ane2pzhZcicBS3Dy0mhD+4lgODaw/yAS24Xp1JcxSyEV6tKDHy4Y6
	 13C2ZnzpSxm/gb626Ehwz3CduPWJk54rThckf/fgG/IZfH4UivEawjgD2soGRsY3xVkFt
	 jqzEMCZtkCmMvS9NTlOCc0Z/i3+PQ9SxHmPXbjE/8nRCGwFTNZ/5csuHOCD76txmoueAW
	 0/DOkTTZ+s9+5qgtJqH8TNTt8qFaW577V8ncVuaFMnWS6Lw570tVJtuARXZa/xM0h2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ppmSLeBaz21egTRmSjJodJ+PxvgMdIJviDpCMW1eT4g=;
	b=2x94+o0Uus1O0NTeE1blV5BDs3ZsVL0cgLZnXvxEuJsP2H929RrmP/2IPaMKJ4lWWAiS
	 Ld6t6lS/zr00bOdifmojFGJxKMDTGwX3hGzme7wWeCkVYOc9NMGvt+rNMvunVXy7rBOnr
	 H4l+Fvcf4j7zQZheT/p0PCUh9bc4LHN1G6ESDjuVfpvLAkdAW4/OUZgMEIequSEhNpOEc
	 MmjjMeL7z/yu4BS0qVrPC+HRvuupuCqCW8Avx9rFags8sJqC05QOA1BAuoiwr0MwZazUi
	 flMd7WEkacUIuutug5UG1Yl5Fq44ZhvcMSeWJvGXkXG2Iq88e9ie6cVRI7rsYZDA1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XizZ9BbD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79CD606A31A;
	Mon, 21 Dec 2026 16:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XizZ9BbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CAF71F000D9;
	Mon, 21 Dec 2026 16:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872363;
	bh=ppmSLeBaz21egTRmSjJodJ+PxvgMdIJviDpCMW1eT4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XizZ9BbDVcmhG26PFIbLCY4vAXZtWVsOxRyiw28ib+juXJSH5vi5pxuX788QWZBjj
	 29u0E8702wXJTr9GGz8be0+4O/SlcXlugU/60eq93uWPS/DcIkqn5L+GaxNunRYf+L
	 RsmIcBfmGzZGmAC1+OdDBB0XuTbL6iET2Hbrd2D2+Tb7LftyaoqtJdhFXpMyCxKjOf
	 ELUcWUTtONdemK8uizqxhr+sxPkZhCE9+Cr6o7e/a08hvDRwQxn/sgxksbzZCmZnnX
	 dwXhQVCm63BCeeMoYcUrsxkK8+Hfp3AQ8q1jXMNLcKkqlFndLOraGiAp9cbWPeV+ZC
	 RRCCPZzwTEkXQ==
Message-ID: <sashiko-outbox-281986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add
 optional global interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-1-373b2dc73f48@oss.qualcomm.com>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
 <20261221-nord-pcie-fw-dt-v6-1-373b2dc73f48@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 16:59:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: PCI: global IRQ added to qcom,pcie-sa8255p
  without PARF reg
--

commit 4807df782f86125ef8ab1a296474fa81fbc1dfdc
Author: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>

dt-bindings: PCI: qcom,pcie-sa8255p: Add optional global interrupt

This commit extends the qcom,pcie-sa8255p PCIe root complex binding to
allow an optional ninth interrupt named "global" in addition to the
eight MSI interrupts.

> diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml=
 b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> index 1f2d098b86384..fb99741a1e88c 100644
> --- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> +++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
> @@ -36,9 +36,10 @@ properties:
> =20
>    interrupts:
>      minItems: 8
> -    maxItems: 8
> +    maxItems: 9
> =20
>    interrupt-names:
> +    minItems: 8
>      items:
>        - const: msi0
>        - const: msi1
> @@ -48,6 +49,7 @@ properties:
>        - const: msi5
>        - const: msi6
>        - const: msi7
> +      - const: global

[Severity: Medium]
Can a driver service the global interrupt without access to the parf
register space?

This schema restricts reg to a single PCI ECAM configuration space entry
with no parf region (unlike qcom,sa8255p-pcie-ep.yaml).  In
pcie-qcom.c, qcom_pcie_global_irq_thread() needs parf MMIO registers
(PARF_INT_ALL_STATUS and PARF_INT_ALL_CLEAR) to inspect and clear it.

Without parf or another status/ack interface, a driver implementing this
binding cannot mask, inspect, or acknowledge the level-triggered global
interrupt, risking an interrupt storm if it asserts.  Today
qcom_pcie_probe() returns early in firmware_managed mode and ignores it.

If the OS is meant to handle controller events via this interrupt, reg
would also need to expose parf; if firmware exclusively owns parf and
link state in firmware-managed ECAM mode, should the global interrupt be
omitted from this binding instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-nord-pcie-=
fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com?part=3D1
