Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566676;
	b=EsKfuLeov4SQtcUWUcpKelqEM57mUFq+wpBS4lyMKoOk9qBWTfEhJYCFWOIo3BxdrwrV
	 n/3tRJajeUY31kNWlVVjl9XW4rOiDPUT9DnK7SWt17vzgHfSQcsDYjH6ZfUhzJylqr9gx
	 BfjCHnnEeMmtcP6Dcnwy14AVAUAYqeBmjC5uBbJb9HAX0jIry4jKm8myuTrydfUk8Bai9
	 OQPPDuijAN59684z7L+9EX+QC5Gn3VpK657jMJbUgaoup3w+/sjqZlUNlt8IzODH0JB2d
	 EL/DIEI9CW2N31nqbo5A7d1IGrX31Eso4EZABkNcY+SwWMIHeJOls9rR7rtn+ALPuYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DQF91eyMe9v7RrwIlffXAWGMpIBKHZpLeIeJ1ENSke8=;
	b=VMGsHbh1e6nHJ27JWvbpH5C/g8GnaihlBKfK4tPCFxOLsjS9n8dEYfRCutLe2JmTOEgZ
	 Raoe4LYqFYyU+CCFeou+Qqay1rO4CqUI0oyl4vyTuvHpUVtYQ8O6CaACgYIk0m3x2Sz01
	 KEJReFxroS9dKZl8I9znoSX9le/BATE5f/UnE9GubjZCt639Ov9H4oER59LZpf4b/ediI
	 /+OYqwx52vf/n7dnPVXEu/q2K1faHiqrHGhf0tu2SLrwwnuYFG2EVhCsi373fCw8zanHi
	 oJA42dWLr7bekJZAs9FmeZ3+3slBiqmjQKhEmpH5DO3sPEXLs8dbHR9k7hhWbK1ijDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0gtD0uf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B55606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 04:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0gtD0uf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8041F000DB;
	Fri, 18 Dec 2026 04:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797566676;
	bh=DQF91eyMe9v7RrwIlffXAWGMpIBKHZpLeIeJ1ENSke8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d0gtD0ufEHn8n4fP0aFwgCIc2hgI7JzEqpdJmP1OM5iTsoPaw+O/st0Eh0iHp0DqT
	 ZjIQ7uJFJPMjtS2c6iZ5ZmYNtlzqnzp6JfWZKvZ5aZOTs4obedJRNNF2qKiFaIW/0E
	 DDJYQO9yZUWGAQHYkfFy50hHUTE7okb+AxNj7TpGMdcufMf8DRB7PYa8nBTJcIXVJj
	 B/e28zqqNAGXZCGmC+MxZ9LxoLUCCer32Twr3W9UICoGtd/ixtKfmpgy3XaWImm4ED
	 9/42pZZKd8fSm2NfQVSIyGoWzgTshw5DC6j4WbGuFEwMWclD6eYea5WZIjRHBFml/j
	 i/HTwCKD/xsFA==
Message-ID: <sashiko-outbox-276678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/DPC: Fix DPC Control read-modify-write on enable
 and disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218035638.3506594-1-rathodpriyank@google.com>
References: <20261218035638.3506594-1-rathodpriyank@google.com>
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
Date: Fri, 18 Dec 2026 04:04:35 +0000

> dpc_enable() and dpc_disable() do a read-modify-write of the DPC Control
> register (PCIe r7.0 sec 7.9.14.3):
>=20
> - If the read fails and returns ~0, the write-back sets DPC Software
>   Trigger and the enable bits of optional features that software must
>   not Set unless they are supported.  In dpc_enable() it also enables
>   DPC, so a write that reaches the port triggers DPC immediately.
>=20
> - DPC Trigger Enable is a 2-bit field in which 01b and 10b both enable
>   DPC, but dpc_disable() only clears bit 0.  The kernel only ever writes
>   01b, so this matters only if something else, e.g. setpci or firmware,
>   changed the field after probe, but in that case DPC stays enabled
>   after suspend or driver removal.
>=20
> Abort without writing DPC Status or DPC Control if DPC Control reads ~0,
> warn and return -EIO from dpc_enable() so dpc_probe() fails cleanly
> instead of logging DPC as enabled, retaining the threaded IRQ, and
> registering a DPC save buffer, and clear the whole Trigger Enable field
> on disable.  Have dpc_resume() continue returning 0 so
> pcie_port_device_resume() still resumes sibling port services.
>=20
> Fixes: 26e515713342 ("PCI: Add Downstream Port Containment driver")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218035638.3506=
594-1-rathodpriyank@google.com?part=3D1
