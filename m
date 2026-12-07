Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648098;
	b=bQAmZvOw9PtribQ95mdykWV/2zgP7RO1DnCsjL6+Ur6emlo2l5aPBgMsqOUSLxgniv9X
	 XXkhMhYHYhrIEVaeF8hDgEDAftFkBX8BENaIv0YDfMySF9uhT2d1fPCWDZ+3wWXgeCAlA
	 vYjnEBef3V+npSAdekGYWtCdHzsyI+CjxlkYJmmqpXhj81PGTC1UCF3bPvEAI0G59I2da
	 Ld5pOFVUN8+syM/93GU9vc+GbvTHFOye1G2uD0js2XxPmladAc2PCStmkIMVxgnoO5Nij
	 o6cHb5e3zYL5ELjAj7NVEQ1XfnFA4YRf3laFCCPnibzOcVmAlf5utACxLJdqbXcRYbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648098;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qYOJGyRN/vDfVv7J4i6We/AqKMi3sTuLgrHFlNvhNKo=;
	b=WIH1xmassmIojxI6FWDgSm1RepfC3rskpYPGi9g/NNGM5ieVF6AUJmrOIK4jyDSrlphE
	 GBk1zQrEc7F+17ZeGMx6QVwskPk13eF4nTkR/2HrWY2Jd6mcTlElB0F54tdIch9AY+TZ9
	 uQbOtMQOMZZeKeV+RZ6EFaxQ1xmCRLxdBcL7QOmJ5G9T93ketZS5++rI/mm/Fa9MaWicS
	 Wwpe4nZTJQ1HwUsfvF2VD6r62NrNWnht91KZo4e3C2QIoCb1cXqf2LJOjgtNK5cFj6XV3
	 9CqvJMN0lfzxEjqW9FJ0w3q7LUghumjmzOmnFBBxejw4SBYvDobMti3eTPOXmnB2BYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTmM2rtz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F18606A32F;
	Mon,  7 Dec 2026 12:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTmM2rtz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C4FC1F0093B;
	Mon,  7 Dec 2026 12:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648098;
	bh=qYOJGyRN/vDfVv7J4i6We/AqKMi3sTuLgrHFlNvhNKo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QTmM2rtzT64Zsq6JDSnoHnuCdOHA/pYtd2QEIMIjAdij/WGNsoofHmyX57zatQO+V
	 puIUEAERAjgUlrgu3evSN1peDbWnj5FE8AMBp2Pdm/bZGBb7zuYbPAXGC797o4I9fH
	 sn3dx2LkOM0AZhMPIZS7dsIvo0BLtWwzKi0z9Enc+DwdWPwce/HQ2Fy/xrhA2eLZE/
	 3YtGMgx4IZ1wpOe5o3Y/mIik2zRfiBvQYAymg83WFa08SehNk10Hiec85ME9POpP7q
	 3GKZNWeMko2WppNoGZc5fVEpG7JAuQbLabvL1+PBo0xtGduYAEljmNjiIA+Ff5Fs0H
	 WnQs3y834Rm5Q==
Message-ID: <sashiko-outbox-254064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 04/14] PCI/TPH: Refactor pcie_enable_tph and add
 requester variant
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chengwen Feng" <fengchengwen@huawei.com>
Cc: kvm@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261207114818.44003-5-fengchengwen@huawei.com>
References: <20261207114818.44003-1-fengchengwen@huawei.com>
 <20261207114818.44003-5-fengchengwen@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:54:57 +0000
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
- [Low] PCI/TPH: undocumented mode type change on pcie_enable_tph() and
  stale tph.rst
--

commit 48e74ba3508f02ee53fe1bcb4c18017260fdae38
Author: Chengwen Feng <fengchengwen@huawei.com>

PCI/TPH: Refactor pcie_enable_tph and add requester variant

This commit refactors pcie_enable_tph() into pcie_enable_tph_ext() with an
explicit requester type argument and keeps pcie_enable_tph() as a wrapper
using pdev->tph_max_type.

> diff --git a/include/linux/pci-tph.h b/include/linux/pci-tph.h
> index 980124dcb0758..f021419251cce 100644
> --- a/include/linux/pci-tph.h
> +++ b/include/linux/pci-tph.h
> @@ -29,7 +29,8 @@ int pcie_tph_get_cpu_st(struct pci_dev *dev,
>  			enum tph_mem_type mem_type,
>  			unsigned int cpu, u16 *tag);
>  void pcie_disable_tph(struct pci_dev *pdev);
> -int pcie_enable_tph(struct pci_dev *pdev, int mode);
> +int pcie_enable_tph_ext(struct pci_dev *pdev, u8 mode, u8 req_type);
> +int pcie_enable_tph(struct pci_dev *pdev, u8 mode);

[Severity: Low]
Should this commit also update Documentation/PCI/tph.rst and note the
parameter type change in the commit message?

This changes pcie_enable_tph()'s mode parameter from int to u8 without
mentioning it in the changelog.  Documentation/PCI/tph.rst still lists the
old int mode prototype under Manage TPH and does not document the newly
exported pcie_enable_tph_ext().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114818.4400=
3-1-fengchengwen@huawei.com?part=3D4
