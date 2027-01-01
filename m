Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798377;
	b=ihUBj46M+i5cfTaALU2JGe6/l+N07RDwfrU5WSPDwPczsUzkNOU4e2RcSc4bz5dpSMP2
	 WgCwiyNs/q/ivpF6HA1QkhMzQ/B4/SNVVaoSoJTEfGwzLkfaaM/XaBZiQmjhXrgDltJrd
	 lDGAlgHYNn3fNUS5dFiqMxwvyWIMAS3Wi0DCOuuRqYhLGHfR4i6hx0yMQMrdFqqd4y0Xh
	 8CasMBbNtHLn/xaK0ThLeth3e392JYwq9l3F1EG/DPGL2ZFPPJdhZ+7VlUpeFOBr1PhiK
	 kLKIrMyG7kN1p0Snh2pMM0lTtTkqVa/84vtm0kFOeN71qSwCpbeJ76Ztfte0KPkayJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798377;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BRjzkzHXSgUeZUI8uXqKO0CBIQZzy+Ebn4W4ixftgqQ=;
	b=rheeSlMydG6BER+rUXb0ggrk+TTMnCsbhQsrrqTAB+IET8vPtIeVTn9RDNwv57pyRmTy
	 PpQAr+qt0IclmmQ5vtY0raLPSGEfCHdfjdyCHUkjHlqO09XoSoM+HVkvyrqPWCwYg8a6u
	 GDp3mdqoDFX1Qn+Rhpz8xbEm0Q5Qatwn/d4gdGQPCF4KQog0Y4pRxLwcrcihHLu/BzaxW
	 Vp0piZU7Ql7x02s7/Z6HrOcR8gsEoldY+/d2+JMz3gCLNU08ZiMyc9KbUl1AISxxdlJxW
	 HG8TzJK5etz/mPMAjwBJn3VErV/FIgMIn/dby+/vAhk+oBD6ynZ0SomHhTGlsKZ5rGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPXa2BCm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CD7606A31F
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 10:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPXa2BCm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178441F000C4;
	Fri,  1 Jan 2027 10:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798798377;
	bh=BRjzkzHXSgUeZUI8uXqKO0CBIQZzy+Ebn4W4ixftgqQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JPXa2BCmS0viOXcD8zMZpkJIc37nB1iD7w6rHHE+bkjL+WYsPZ4y2H5Sh+f+ZU+xF
	 1n8h1gLff85bRxfMnVejzMURFh4QSj3h7f9dt8ravbI9/VlTw9NY16q47bJW9jwnvJ
	 x/ZrwAcZmUeqYqlRP+L4r5toD/fNZ2hAnK2rFj9zeePPv8IUDbKXcFFLlGE3neTKxi
	 H2+/qeGYjbvYSmd/oWqIqpC+0MDm3IyIil6JOoxIXC6fcWFW2juj0NNDyn1YehhTEN
	 s71kMj+8VucauoT16eP7NDgTGOcks0Lexe+qIe+t1N3AsR5+sHvcoBh3luFE++hB+t
	 XwRkVPSv8yqGA==
Message-ID: <sashiko-outbox-294651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI/PM: Restore bridge bus numbers before platform
 power-up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olliver Schinagl" <oliver+list@schinagl.nl>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20270101095043.51419-1-oliver+list@schinagl.nl>
References: <20270101095043.51419-1-oliver+list@schinagl.nl>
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
Date: Fri, 01 Jan 2027 10:12:55 +0000

> From: Oliver Schinagl <oliver@schinagl.nl>
>=20
> After system sleep the bus number register of a PCI bridge can be back at
> its reset value of 0 until pci_restore_state() writes the saved copy. On
> system resume, pci_pm_resume_noirq() calls pci_pm_default_resume_early(),
> which calls into the platform first, through pci_power_up() and
> platform_pci_set_power_state(), and restores the saved state only
> afterwards.
>=20
> Firmware may need those bus numbers in the power-up method. On
> Broadwell-era MacBooks (tested on a MacBookPro12,1) the _PS0 method of
> the root port that holds the AHCI SSD (RP06) polls the class code of
> the SSD behind it, until the link is up and the class reads as mass
> storage, for at most one second. AML locates the device below the
> bridge through its secondary bus number, so with that still 0 the class
> [ ... ]
> skip bridges whose current_state is PCI_D3cold during system resume. Their
> config space, including the bus numbers, is restored by pci_restore_state=
()
> after the platform power-up, as before.
>=20
> Signed-off-by: Oliver Schinagl <oliver@schinagl.nl>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101095043.5141=
9-1-oliver+list@schinagl.nl?part=3D1
