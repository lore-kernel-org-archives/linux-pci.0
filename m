Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891631;
	b=2S4RsYz79ly9mZNIq8tpVKpvZJL+Bha7KUh0pNm+eZl/iITHM6ezWX5b1oWDKSSOewQ8
	 rlxgMBCK/1TAaen5vok5V8/LxVwPV36wSqllmGJxxxhLTGhSA6gcAmBwfhOuBdrQzySPQ
	 lT5uySDzlmDTVrvGTaYesnhnmomW4OzDiiKc3/Rcw93GTK6XkP2OR5mJ3dvVihaJa0sF3
	 bDetsctIGXm9Bq3cD1Ktjk6JdekYw+D157ZcxejOHTuDj37LIAnp8Ni5uXYdx1euwT6Wa
	 069LtgXoKokf3IY0TG37ZKxJ8mHnfb10L6e7yjj63pfIFroFj+g4yib388P9TwV2uYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iWIIRRcmHklaoiUa0Ega7wRDqTb0nmBTMVbfoua71lw=;
	b=2aZeYY+V5aTsps+RL9NGjMml7KBkh17RZT1aEh34LJd26aoVqRc6BxLBKgWLdWZLEIbP
	 vy7d4eFw29w5b24c7dXz8EAqTv/datb3/aSbpWT1elMwvFjc7w4BAi6/fSG36kUH3M0hA
	 LWRJ6ji7kobpepEzts9PzRD+pDrWzQuJ3HhOho110JMuDyDhrrXdYLeetkeuskghFGx3Y
	 qeqes5VZMmH0CZOX/Zp+PNDrPblaJk8HpQZOcFukfM5W+0u1VfqLGuyQ6D6bJX1Kmkwup
	 3jx1bqRyKpj8aaXeqL5qsHQTM0DT40dBCABOFGL+7DvZjS6579aCkdVzwuc2VG4vZCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XLV/jQmn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B68606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 08:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLV/jQmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47051F00936;
	Thu, 10 Dec 2026 08:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891630;
	bh=iWIIRRcmHklaoiUa0Ega7wRDqTb0nmBTMVbfoua71lw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XLV/jQmno+h+1wRj7rQCDMZFYvQ+kxgLquHe8MWENUU/xb/kshXXnX5CEKasNT8RE
	 QJG4SumKC3HGc5L755bN8HZ4+gnKsyvNEPK0zdJlNlgyfj7BxBZYXLOPqh+fNmgMCA
	 iT0uju1NNUsaNHW1BLVbZp7T89Q6UgW3GV5HL9xlqTU6JwKfYZKPsciNJg4peRkfjm
	 onK6uOHyFyI7ya/xks9uKmQfmFoQpV+hx/pWmVSl1XLMfPcHDD/gG9kjuaQVLVJYID
	 4qbgB+bNoEvrHYED3s0W2NjAj0ejaOuUnPH289ji4OUmVqG0261Lfm5WbGOF6CWD4X
	 XY/7OlqklVhpw==
Message-ID: <sashiko-outbox-260536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: qcom: Mask PARF_INT_ALL_3 events on Nord
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261210082249.828845-1-shengchao.guo@oss.qualcomm.com>
References: <20261210082249.828845-1-shengchao.guo@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 08:33:50 +0000

> On Nord, the PARF_INT_ALL_3 interrupt group is unmasked out of reset
> (PARF_INT_ALL_3_MASK reads 0x43fff), and its events are routed to the
> same 'global' IRQ as PARF_INT_ALL. The driver neither handles nor clears
> any of them, and the global IRQ handler only looks at
> PARF_INT_ALL_STATUS.
>=20
> Some endpoints send a Device Readiness Status (DRS) message after link
> up, e.g. the SK hynix HFS001TFM9X186N NVMe drive (1c5c:1069). This
> latches DRS_MSG_RECEIVED (bit 12) in PARF_INT_ALL_3_STATUS and keeps
> the level triggered global IRQ asserted. The threaded handler then runs
> in a tight loop with PARF_INT_ALL_STATUS reading 0, starving other work
> and stalling the boot (RCU/SRCU stall warnings).
>=20
> Mask all PARF_INT_ALL_3 events and clear any latched status on Nord in
> qcom_pcie_host_init(), after ops->post_init() and before PERST# is
> deasserted, so the mask is in place before the endpoint can send DRS.
> PARF_INT_ALL_3_MASK is reset along with the controller core, so doing
> it in qcom_pcie_host_init() covers every path that resets the core:
> probe (before the global IRQ is requested), qcom_pcie_reset_root_port(),
> and system resume through dw_pcie_resume_noirq().
>=20
> Fixes: f75d2d64fff1 ("PCI: qcom: Add Nord PCIe controller support")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210082249.8288=
45-1-shengchao.guo@oss.qualcomm.com?part=3D1
