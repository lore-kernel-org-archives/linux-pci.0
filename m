Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354310;
	b=tknSaFD5x9yOUydr30r79gBS3f5tkJI32RsAfjGjj9WuPQr0zQgKxe8AjZUgUQKPvita
	 7mLEFDPS3llRXfBZl9ksknZJwlYtlf/eh47N+pMZ5/N0iWT1aHKcgiD/Ri23VxLlf/0Uc
	 JXWvxoQh3bsfTof9Fb2NcS8m950LbL2uwe9TMfZw3MmhBv0HF/SqmcADdlk5QTwbr/SIz
	 yhO1BJ63SCFJlngZOjEOSwsfA8obkFcDaCJsIK0hjO+191xAR0V/JNUbjxLj2DThibvml
	 Fu9VfDUPAXsBD8B5mr8zh3Kz73wMfYWXUcYZiPEd2X6kKDzHgAkd+0abtvBVR86LU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yY2XZKucJrB0SW+gEUle/VmSh8BpCwecr7Qnj7FhN8A=;
	b=Rjeqr+Zl3n7RmbDXIx4rUUehKQP3fUPdHhNYrxkaqOChP5LeV9cW0Px8RMooHN6/9bS4
	 Jf47Ynjsg3EHXfXjjvoi7rn6KQsEMDOG0/Qbyysslu/ZT2o7+JrcIRdR0bDTh+ygS6LWs
	 onkm5df/PocRKYND0uLET4gPOGeOjKe3nf4vewBRevtLP0bzv2ydxvYxpt7K+GpY1Fl/4
	 1HRTjfl0VHiueqYGKOBqoW15WPrRz/6kQO7iw0AEXAgu88znVrEVYc1NdbacPzSd15vJd
	 vcqfLg7xcB8V4G5g6x8g0mTGhQv6AnNSktdwZ8kSpOs8Wgws24RLv/A5BqlahvAIrZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASSBg48K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4488B606A322;
	Fri,  4 Dec 2026 03:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASSBg48K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6FBC1F00897;
	Fri,  4 Dec 2026 03:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354309;
	bh=yY2XZKucJrB0SW+gEUle/VmSh8BpCwecr7Qnj7FhN8A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ASSBg48KcZ0YFa42vbasFpAtqACmQzL0tlwT0jZKECbkgpmFl/tSZIbRoM09vARPU
	 8cPSHZJcQC+cl37UfLZOVk+xis7xAz5+1P9fXNoIIBWYHom1B0vul0aZ4JLs9jlcZO
	 ieJXB5dvj+vLSMHjEF9sm4W/vZzYbSE8aFPrGAdIUNK0C4GFjXwzP6UdXx48l2VtaW
	 JJL0QEqIgsYEx0+KqcByZfoL9Pak8fFm17/nZqM8xLNhEV4IhwKNofi/quTF1z9ji1
	 7e3pfiwA9OHkxN1crlx0MlrPdyaoMjONXhan/eItT8dOavHn7ouAqQYFO9TyN7C6Tf
	 jsn6rAFsBnbfQ==
Message-ID: <sashiko-outbox-249031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] arm64: tegra: Enable and mark the Tegra264 GPU
 PCIe controller as ATS supported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikko Perttunen" <mperttunen@nvidia.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-b4-t264-igpu-pci-v2-5-e36cd85f4778@nvidia.com>
References: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
 <20261204-b4-t264-igpu-pci-v2-5-e36cd85f4778@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 03:18:29 +0000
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
- [Low] arm64: tegra: ats-supported violates nvidia,tegra264-pcie DT
  schema
--

commit f019de47724a62a26cf927081ed9043a478dfabc
Author: Mikko Perttunen <mperttunen@nvidia.com>

arm64: tegra: Enable and mark the Tegra264 GPU PCIe controller as ATS suppo=
rted

This commit enables the internal GPU PCIe controller (pci@c000000) in
tegra264.dtsi and adds the ats-supported property to it.

> diff --git a/arch/arm64/boot/dts/nvidia/tegra264.dtsi b/arch/arm64/boot/d=
ts/nvidia/tegra264.dtsi
> index 4c8b320ecc403..9f39b5c52a018 100644
> --- a/arch/arm64/boot/dts/nvidia/tegra264.dtsi
> +++ b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
> @@ -3580,6 +3580,7 @@ pci@c000000 {
>  			iommu-map =3D <0x0 &smmu2 0x10000 0x10000>;
>  			msi-map =3D <0x0 &its 0x210000 0x10000>;
>  			dma-coherent;
> +			ats-supported;

[Severity: Low]
Will adding ats-supported here fail make dtbs_check against the
nvidia,tegra264-pcie binding?

Documentation/devicetree/bindings/pci/nvidia,tegra264-pcie.yaml sets
unevaluatedProperties: false without declaring ats-supported, and
ats-supported is only defined locally in host-generic-pci.yaml rather than
/schemas/pci/pci-host-bridge.yaml# (with DT_SCHEMA_MIN_VERSION at 2024.4).

Updating nvidia,tegra264-pcie.yaml to allow ats-supported would keep
Tegra264 DTBs passing schema validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-t264-ig=
pu-pci-v2-0-e36cd85f4778@nvidia.com?part=3D5
