Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555450;
	b=nThlLP4FlH8aVGqMEl+C2yE4xgS0FZT47e55eLcyEXWJNLdgWK/UfaC1QJrIvJTY3pjY
	 OzjbZIDUx4eyoFebckaRvaFe0b/vPcha+5wf1zublUpeVtcbBBh86NKh/VBUHJDbqtK2V
	 KoLs0/6ymZXULPuLwu8+O7nS3cx27XB+YanGrkSeQIu7TlH5tmMxxlvQnZnWUltlADKkJ
	 tR1a/o9//YWieSaCXxDCqQ2iBfGoArIp4tfXMHh88nvlDOw3PjxErg3cFrPLcDz0aHV8E
	 dKZbGsq8hGTelSvi1eDiWWl5SL+RCPBLQUuBl1nDplUQQxi0kNI2urufjhGi2HjoJ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i4kXIx2zTamP6X9j5c2nZlaEu+KD+Q6uNDg5Y72FnIM=;
	b=0wXiSJhh60bpXPo7WQBroP6t7LoXui+oFw5wNotPMazLo+Sw0mOiBkOJFdgsHFMjBS4L
	 RcX8lOrwpzvYEeevAo+140AzgTlSjr1hJ/e4FMYCBt0JSiSc/14V+GMFY2cgrg7h+Q0CQ
	 5r8gnkAmwVYfaRhHjnWbf51qwkB/AkaG/Xi07EQS9077X0xCqW/25wrH0yrJMKZkw3Uvg
	 gM93li5i16MwDuH3+B6QZtrlRvpNV4BfOQK4F1T5pEUAqMLUJjK0RpkU5KMMUUgnVvqRX
	 lsITHMF5JvgvU0cOWNZij/vJUejQsTqscCmaO8D9T77PL7y+cSykgrds/LskuJMbMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOGJnyrW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B0D606A31F
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 14:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOGJnyrW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54EC61F000DB;
	Tue, 29 Dec 2026 14:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555450;
	bh=i4kXIx2zTamP6X9j5c2nZlaEu+KD+Q6uNDg5Y72FnIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eOGJnyrWaYWpIrzyx1Q3pQjtqJRujrZXBCYsueb57kKPljTBgYWP+isgHDs8CdhIf
	 6w0jqSgsEkAA598C9co3mZzObzmQSMiS7Ic7xJeOXUjdalfQqaIVjiMehnDR6KwFyX
	 f3getBJsaZfpmYhm4T+B6UmQVKK7Pu2QiKMBUNp7tDipLaCwlZkuY6c1xtaMAx49Oy
	 F+aNaxBwEzlvJb7JSjHbRYCC40CwNFiwaVUmbxWNltzquY3CCp6BADJ173eGsry77M
	 X8pPXWSvaE8WtU/xa6+yg7Cov6JyK2+wr5Fe2B7dnxuhxwUAbFa2vWuESVIDgr78wh
	 2tYgRKektutIg==
Message-ID: <sashiko-outbox-291660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: dwc: Rename 'dw_pcie_mask_msi()' to
 'dw_pcie_detach_msi()'
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261229143646.47343-1-manivannan.sadhasivam@oss.qualcomm.com>
References: <20261229143646.47343-1-manivannan.sadhasivam@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 14:44:09 +0000

> dw_pcie_mask_msi() is only detaching the chained MSI handlers from the
> parent IRQs and not really masking the MSIs. So the API name is misleading
> and conflates with the existing 'irq_mask/irq_unmask' callbacks.
>=20
> So rename it to dw_pcie_detach_msi() to match its working.
>=20
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229143646.4734=
3-1-manivannan.sadhasivam@oss.qualcomm.com?part=3D1
