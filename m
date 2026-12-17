Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511797;
	b=WcMsczG3E5N680dYY5bMOZXrNRMcTccV4Y8PsxFq9EoGb+rKH0/+kFSnZxlcwaB8picM
	 Rdo7aZcqm6B9gCGmJDwtIqMDHs+tiT4lKyTB0FYqDnxQ6gFfrjJzK6Nsxf+gQiuXAtf3S
	 labCp6IoalqWsm9RpvDwcKhjUBMbibGhCQ5ZFDOYTq+XNiDHssOoGQp6EMPaU22/qRKln
	 2Pp6+e8WzjEKt3slpTQrBzw4tzYwgxhmq1Xmf61iflK9k+YzU7s9oRJZlx3lMyEkRXUgq
	 OptD+LIMKpH5CeiIukCuCce2BALeVciT5Bj0sjy2Vp2xu216iBde/J4qyAaE7fQbBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p1bf2QKjJsopNOdyi7ZP42TZjemZKMMrb8ZDGgJe5g4=;
	b=f4Lk2ZP3fJEuLDrgnchGWMzXXbQHjvX3r/PaArMlvFZTKsjbEHHLAaYf5LYaiVudperX
	 dY6uG4Gjs0UN/vFdm3XmWp6XXDEmrnbvf9e71gmE0dhE+WQin6i2CVzpT1ic+0E0NEujW
	 JMGjDsGaDBwb+k9azJgRbjQ30ud1mkRYep74iArXJ+FTff3sezsV/5Ke2gcAHdJ5r1U4R
	 vbzGmfJNyGMmFmaSYJk6fRcCFZkGrhhbtc3cU0crb1DUqNzrZTAF3lJTOU4uAwLZpj557
	 xFgntiyj4ViI6KOrc+MMg947R/BL2RVfBJnbuZP5Ta/wLE6YP4MpVNIPYo+4Jv3tpiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqmBlO+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13691606A331;
	Thu, 17 Dec 2026 12:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqmBlO+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14691F0156D;
	Thu, 17 Dec 2026 12:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511796;
	bh=p1bf2QKjJsopNOdyi7ZP42TZjemZKMMrb8ZDGgJe5g4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WqmBlO+K2YAJrB7FF8VPG2dURVLyMF3huiMAXC+yFRrcb8Suzi8voIHQTtQB2w6Ta
	 XFOcexQiX6MuFNOLam1qLhmmzsvv4QwlvU38hvDxhkco2Nq11ssqDAwL3F/01w2At+
	 +f+2TC9Y2VlmYU6qlBatWXZgobVMh/4No3ROIKAtEMGgXjmMiI3DA9TtPnrEIBr9HG
	 NjUxc8wfDaS3EAEiOEfmoTUXS/mi+yxUCoTnRhAaMZ58YNh8l0JRwCEBnmnDqRqMJU
	 PPtpx1sOiVPgfj7XkAP1CSNm0U1c39Z03vvOZToR0djgbGfNSa9Te/nHphD8U+whYA
	 IMUSCNvuO488g==
Message-ID: <sashiko-outbox-275264@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/12] riscv: dts: sophgo: Add the dual-socket SG2042
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-pci@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-sg2042-pisces-v1-10-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-10-f0466c2bda53@iscas.ac.cn>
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
Date: Thu, 17 Dec 2026 12:49:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] riscv: dts: sophgo: missing ziccrse disables qspinlock in
  sg2042-dual-cpus
--

commit bcccd22cc697f4d72a8b5f5b546f2a51b697c01d
Author: Han Gao <gaohan@iscas.ac.cn>

riscv: dts: sophgo: Add the dual-socket SG2042

This commit adds the devicetree files for the dual-socket SG2042,
describing its 128 harts, interrupt controllers, NUMA topology, and
peripherals across both sockets.

> diff --git a/arch/riscv/boot/dts/sophgo/sg2042-dual-cpus.dtsi b/arch/risc=
v/boot/dts/sophgo/sg2042-dual-cpus.dtsi
> new file mode 100644
> index 0000000000000..a38ef8156b676
> --- /dev/null
> +++ b/arch/riscv/boot/dts/sophgo/sg2042-dual-cpus.dtsi
> @@ -0,0 +1,4836 @@

[ ... ]

> +		cpu0: cpu@0 {
> +			compatible =3D "thead,c920", "riscv";
> +			device_type =3D "cpu";
> +			riscv,isa =3D "rv64imafdc";
> +			riscv,isa-base =3D "rv64i";
> +			riscv,isa-extensions =3D "i", "m", "a", "f", "d", "c",
> +					       "zicntr", "zicsr", "zifencei",
> +					       "zihpm", "zfh", "xtheadvector";

[Severity: High]
Should "ziccrse" be included in riscv,isa-extensions for cpu0 through
cpu127, matching the single-socket SG2042 in sg2042-cpus.dtsi (added in
commit 6ebff712f4b4 ("riscv: dts: sophgo: add ziccrse for sg2042"))?

Without ziccrse, riscv_spinlock_init() disables qspinlock_key under
CONFIG_RISCV_COMBO_SPINLOCKS and falls back to ticket spinlocks across
all 128 cores, making contended locks bounce a shared cacheline across
sockets instead of spinning locally on per-CPU MCS nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-sg2042-pis=
ces-v1-0-f0466c2bda53@iscas.ac.cn?part=3D10
